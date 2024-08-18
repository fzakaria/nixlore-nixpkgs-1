From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 18:11:55 +0000
Message-ID: <334715.rc1721032074@nixpkgs.nixlore.dev>
In-Reply-To: <334715.rc1720964060@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.rc1720964060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1721032074
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
> @@ -59,6 +69,20 @@ buildPythonPackage rec {
> [...]
> +    "test_nested_graph_interrupts"
> +    "test_pending_writes_resume"
> +    "test_fork_always_re_runs_nodes"
> +    "test_remove_message_via_state_update"
> +    "test_channel_values"
> +    "test_invoke_two_processes_in_out_interrupt"
> +    "test_cancel_graph_astream"
> +    "test_cancel_graph_astream_events_v2"

I only removed the tests requiring to create database with random names.
