From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: 0.3.7 -> 0.3.8
Date: Fri, 12 Jul 2024 08:43:51 +0000
Message-ID: <326337.c2225108157@nixpkgs.nixlore.dev>
In-Reply-To: <326337@nixpkgs.nixlore.dev>
References: <326337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326337#issuecomment-2225108157
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that removing duckdb-engine from [langchain-community](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/langchain-community/default.nix#L94) when using python 3.12 should be enough to fix it. It seems to be used only for tests.
