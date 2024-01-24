From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:46:40 +0000
Message-ID: <283447.c1908056808@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908056808
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We used to add Elixir to the PATH through `wrapProgram` and we also added some Rebar3 path. It looks like we need to add those to the service now.

I don't understand why Rebar3 is needed. Is it just an extra precaution, or is there something I am not aware of?
