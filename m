From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.15.x -> 1.16.x
Date: Thu, 04 Jan 2024 20:52:54 +0000
Message-ID: <278734.c1877745573@nixpkgs.nixlore.dev>
In-Reply-To: <278734@nixpkgs.nixlore.dev>
References: <278734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278734#issuecomment-1877745573
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading on the elixir lsp it supports only erlang 26 with elixir 16, that could be the reason of the failure.
making the switch from erlang 25 to erlang 26 makes just about everything fail.

I've tried building elixir-ls with elixir_1_16 from erlang_26 but that fails as well, I'm going to close this for now, and just try again when elixir ls builds fine with latest elixir.
