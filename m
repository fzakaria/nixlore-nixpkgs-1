From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP sparkle: init at 2.6.4
Date: Sun, 19 Jan 2025 00:05:33 +0000
Message-ID: <374790.rc1921285787@nixpkgs.nixlore.dev>
In-Reply-To: <374790.patch.9fc2e3f9f6d7@nixpkgs.nixlore.dev>
References: <374790@nixpkgs.nixlore.dev> <374790.patch.9fc2e3f9f6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374790#discussion_r1921285787
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "sparkle";
> +  version = "2.6.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/sparkle-project/Sparkle/releases/download/${finalAttrs.version}/Sparkle-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-UGEqBgOKvJMfFgEdeQO4Mmo2LBB02rzLcYQEzo5YXws=";
> +  };

Why not fetchFromGitHub?
