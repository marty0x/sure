class AllowNegativeBasisBorrowOutstanding < ActiveRecord::Migration[8.1]
  def up
    remove_check_constraint :families, name: "families_basis_borrow_outstanding_usdc_nonnegative"
  end

  def down
    add_check_constraint :families, "basis_borrow_outstanding_usdc >= 0", name: "families_basis_borrow_outstanding_usdc_nonnegative"
  end
end
