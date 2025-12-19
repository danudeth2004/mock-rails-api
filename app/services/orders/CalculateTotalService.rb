module Orders
  class CalculateTotalService
    def self.call (order)
      new(order).call
    end

    def initialize(order)
      @order = order
    end

    def call
      @order.items.sum { |item| item.price * item.quantity }
    end
  end
end
