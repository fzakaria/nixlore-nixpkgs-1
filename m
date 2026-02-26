From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Thu, 26 Feb 2026 17:58:51 +0000
Message-ID: <384728.rc2860513518@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2836353497@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2836353497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2860513518
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-sdk/package.nix b/pkgs/by-name/xa/xash-sdk/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  wafHook,
> +  python3Packages,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "xash-sdk";
> +  version = "2.4";

Could you mention it in the comment above it? For me it wasn't at all obvious to look there.
