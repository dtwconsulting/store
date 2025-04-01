require "test_helper"

class ProductMailerTest < ActionMailer::TestCase
  test "in_stock" do
    mail = ProductMailer.with(product: products(:tshirt), subscriber: subscribers(:david)).in_stock
    assert_equal "Newly In Stock!", mail.subject
    assert_equal [ "dwilliams@dtw-consulting.com" ], mail.to
    assert_equal [ "dwilliams@dtw-consulting.com" ], mail.from
    assert_match "Good news!", mail.body.encoded
  end
end
