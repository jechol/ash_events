# SPDX-FileCopyrightText: 2023 ash_events contributors <https://github.com/ash-project/ash_events/graphs/contributors>
#
# SPDX-License-Identifier: MIT

defmodule AshEvents.Accounts.Address do
  @moduledoc false
  use Ash.Resource,
    data_layer: :embedded

  attributes do
    attribute :street, :string, allow_nil?: false
    attribute :city, :string, allow_nil?: false
    attribute :state, :string, allow_nil?: false
    attribute :zip_code, :string, allow_nil?: false
  end

  actions do
    defaults [:read, :destroy]

    create :create do
      primary? true
      accept [:street, :city, :state, :zip_code]
    end

    update :update do
      primary? true
      accept [:street, :city, :state, :zip_code]
    end

    action :__input_warning_marker, :boolean do
      argument :__input_warning_marker, :boolean, public?: false

      run fn input, _context ->
        {:ok, input.arguments.__input_warning_marker}
      end
    end
  end
end
