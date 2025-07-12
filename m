From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maplestory-cursor: init at 1.0.0
Date: Sat, 12 Jul 2025 19:45:08 +0000
Message-ID: <424590.rc2202890778@nixpkgs.nixlore.dev>
In-Reply-To: <424590.patch.4bc4426ef0f4@nixpkgs.nixlore.dev>
References: <424590@nixpkgs.nixlore.dev> <424590.patch.4bc4426ef0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424590#discussion_r2202890778
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # build deps
> +  clickgen,
> +  python3Packages,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "maplestory-cursor";
> +  version = "v1.0.0";

```suggestion
  version = "1.0.0";
```
