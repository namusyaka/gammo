require "test_helper"

class GammoTest < Test::Unit::TestCase
  test 'has a version number' do
    refute_nil ::Gammo::VERSION
  end

  test '#new constructs a parser' do
    assert Gammo::Parser.new('</').instance_of?(Gammo::Parser)
  end

  test 'keeps literal ampersands in multibyte text' do
    text = '本と雑誌&音楽'
    assert_equal text, Gammo.new("<p>#{text}</p>").parse.css('p').first.inner_text
  end

  test 'keeps unknown entities after decoding earlier references' do
    html = '<p>日本語&amp;本&unknown;末尾&</p>'
    assert_equal '日本語&本&unknown;末尾&', Gammo.new(html).parse.css('p').first.inner_text
  end
end
