From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed: Fix runtime error with libgpg-error
Date: Mon, 21 Oct 2024 12:05:28 +0000
Message-ID: <349880.rc1808666420@nixpkgs.nixlore.dev>
In-Reply-To: <349880.rc1807910589@nixpkgs.nixlore.dev>
References: <349880@nixpkgs.nixlore.dev> <349880.rc1807910589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349880#discussion_r1808666420
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
> @@ -2,8 +2,63 @@
> [...]
> +  };
> +in
> +
> +appimageTools.wrapAppImage rec {
> +  inherit pname version meta;
> +  src = src';
> +
> +  extraPkgs = pkgs: ([

resolved by: 172d66c38e22c0e56a2a9362963bdc692601eb1d
