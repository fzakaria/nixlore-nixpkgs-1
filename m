From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 23:33:17 +0000
Message-ID: <317311.c2148577653@nixpkgs.nixlore.dev>
In-Reply-To: <317311@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#issuecomment-2148577653
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older `elixir` versions should be dropped, there are far too many of them. Packages have to be fixed/moved forward.
Elixir 10-14 are broken here.

https://hexdocs.pm/elixir/compatibility-and-deprecations.html

~~I want to drop up to Elixir 1.14. Unless some application *really* needs Elixir 1.14. (Can't be fixed.)~~
