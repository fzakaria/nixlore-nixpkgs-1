From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Fri, 20 Dec 2024 15:38:23 +0000
Message-ID: <366645.c2557238883@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2557238883
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I also think it would be good idea to make default the latest stable versions of both Erlang and Elixir. You should go an extra mile if you want the older version of a program, not the other way around.

Also according to this https://hexdocs.pm/elixir/1.18.0/compatibility-and-deprecations.html security patches are applied only to Elixir 1.14 and above so the older ones should probably be removed from Nixpkgs as they are unsupported by Elixir team anymore.
