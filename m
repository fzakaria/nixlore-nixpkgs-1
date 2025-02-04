From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Tue, 04 Feb 2025 01:58:20 +0000
Message-ID: <375212.c2632585047@nixpkgs.nixlore.dev>
In-Reply-To: <375212@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#issuecomment-2632585047
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think these failures are caused by this PR. For example, I started investigating `gama`, which my nixpkgs-review run indicates was broken by this PR. It failed to build locally both before and after this PR , despite working on Hydra (which I know is the case because it was originally fetched from cache.nixos.org before I passed the `--check` flag to `nix-build`)
