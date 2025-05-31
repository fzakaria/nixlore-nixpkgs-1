From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpa2-leaf: init at 0.2
Date: Sat, 31 May 2025 01:29:23 +0000
Message-ID: <412538.rc2116979410@nixpkgs.nixlore.dev>
In-Reply-To: <412538.rc2116965398@nixpkgs.nixlore.dev>
References: <412538@nixpkgs.nixlore.dev> <412538.rc2116965398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412538#discussion_r2116979410
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaf-arpa2/package.nix b/pkgs/by-name/le/leaf-arpa2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  quick-sasl,
> +  lillydap,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # leaf is already used
> +  pname = "leaf-arpa2";

Makes sense. Will fix. Thanks!
