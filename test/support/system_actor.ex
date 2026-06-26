# SPDX-FileCopyrightText: 2023 ash_events contributors <https://github.com/ash-project/ash_events/graphs/contributors>
#
# SPDX-License-Identifier: MIT

defmodule AshEvents.EventLogs.SystemActor do
  @moduledoc false
  use Ash.Resource,
    domain: AshEvents.EventLogs

  actions do
    action :__input_warning_marker, :boolean do
      argument :__input_warning_marker, :boolean, public?: false

      run fn input, _context ->
        {:ok, input.arguments.__input_warning_marker}
      end
    end
  end

  attributes do
    attribute :name, :string, primary_key?: true, allow_nil?: false
    attribute :is_system_actor, :boolean, allow_nil?: false, default: true
  end
end
