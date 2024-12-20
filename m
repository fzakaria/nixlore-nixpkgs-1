From: "calops" <calops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Fri, 20 Dec 2024 14:48:48 +0000
Message-ID: <366645.c2557153833@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2557153833
X-GitHub-Login: calops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main interogation is why `pkgs.erlang` points to `pkgs.erlang25` instead of just the latest released version, as would be intuitive? The elixir package is just picking up whatever default erlang version is defined in nixpkgs.

But if we want to be conservative with these upgrades, it would maybe make sense to also distribute elixir packages compiled with the latest erlang instead of just the default one? I don't know how to name it but it sounds like a common enough use-case to me.
