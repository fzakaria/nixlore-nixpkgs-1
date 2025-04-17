From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_25: 25.3.2.19 -> 25.3.2.20, erlang_24: mark end of life
Date: Thu, 17 Apr 2025 13:14:07 +0000
Message-ID: <399349.c2812860237@nixpkgs.nixlore.dev>
In-Reply-To: <399349@nixpkgs.nixlore.dev>
References: <399349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399349#issuecomment-2812860237
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wget is failing on release-24.11, which is in the dependency chain for akkoma and pleroma.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399349`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- akkoma
- pleroma

  :white_check_mark: 37 packages built:

- cl
- couchdb3
- ejabberd
- elixir (elixir_1_17)
- elixir-ls
- elixir_1_10
- elixir_1_11
- elixir_1_12
- elixir_1_13
- elixir_1_14
- elixir_1_15
- elixir_1_16
- elixir_1_18
- elvis-erlang
- erlang (erlang_25)
- erlang-ls
- erlang_nox
- erlfmt
- ex_doc
- lexical
- lfe (lfe_2_1)
- livebook
- mercury
- mix2nix
- mobilizon
- notmuch-bower
- plausible
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- rebar
- rebar3
- sonic-pi
- tsung
- wings
- yaws
