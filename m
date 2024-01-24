From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 13:01:38 +0000
Message-ID: <283447.c1908079289@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908079289
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't know about Rebar3. I'll hazard a guess that it's necessary for Erlang dependencies like [`poolboy`](https://github.com/devinus/poolboy). I've never used a direct Erlang library in a livebook, but I could imagine one being a dependency of some Elixir library (but I can't think of an example).

I'll leave it in for now then. I have put the wrapper back in, so everything should work as expected now. Because we're already depending on elixir, I figured there wasn't much reason to keep erlang out as well in order to use the ERTS.
