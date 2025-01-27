From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Mon, 27 Jan 2025 23:33:39 +0000
Message-ID: <375874.c2617132980@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2617132980
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't appear to be a Nix specific issue.

My testing agrees

When using dx from cargo (without optimization feature) I have a successful build which is unsurprising.

When using dx from this PR (with optimization feature) and in a `nix develop` shell, I get the failure from using the same dx to build within a flake

When reinstalling dx from cargo with optimizations flag enabled I get the same error
