From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option for `rebar3` to use the current erlang version
Date: Thu, 21 Nov 2024 20:33:14 +0000
Message-ID: <357636.c2492246750@nixpkgs.nixlore.dev>
In-Reply-To: <357636@nixpkgs.nixlore.dev>
References: <357636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357636#issuecomment-2492246750
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both can be done already:

    `beam_nox.interpreters.erlang_27` (nox version without wxwidgets but also without other features)
    `beam.packages.erlang_27.rebar3` (rebar3 version with erlang_27 as a dependency)

Credit goes to @xanderio
