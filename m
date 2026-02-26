From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Thu, 26 Feb 2026 18:02:40 +0000
Message-ID: <384728.rc2860533242@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2836346881@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2836346881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2860533242
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-sdk/package.nix b/pkgs/by-name/xa/xash-sdk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  stdenv,
> +  wafHook,
> +  python3Packages,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xash-sdk";

Yeah, but https://github.com/ValveSoftware/halflife actually is SDK and not a game. So I decide to name it with a "SDK", to distinguish from the game (or engine)
