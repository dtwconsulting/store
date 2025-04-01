class ProductMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.product_mailer.in_stock.subject
  #   mail to: params[:subscriber].email, subject: I18n.t("product_emailer.in_stock.subject", locale: locale)
  #
  def in_stock
    @product = params[:product]
    mail to: params[:subscriber].email, subject: I18n.t("product_emailer.in_stock.subject", locale: locale)
    # mail to: params[:subscriber].email
  end
end
