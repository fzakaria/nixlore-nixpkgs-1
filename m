From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 17:35:31 +0000
Message-ID: <309100.rc1594394485@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1593975601@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1593975601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1594394485
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    repo = "language-tools";
> +    rev = "@astrojs/language-server@${finalAttrs.version}";
> +    hash = "sha256-OfPe2bGcYWXZHkFc0iCiU3dPxbSsxX+ZVN6Fd7bMf9o=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/packages/language-server";
> +
> +  pnpm-deps = stdenvNoCC.mkDerivation {

Updated this derivation
