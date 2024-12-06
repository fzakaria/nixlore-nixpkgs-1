From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Fri, 06 Dec 2024 22:14:22 +0000
Message-ID: <362297.rc1874053939@nixpkgs.nixlore.dev>
In-Reply-To: <362297.patch.7115a5f5eba8@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev> <362297.patch.7115a5f5eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#discussion_r1874053939
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yao-pkg/package.nix b/pkgs/by-name/ya/yao-pkg/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    owner = "yao-pkg";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-AQ+PVIWYgrflDsauxCfmvo40imlTAOW3vXhMtN+eKq4=";
> +  };
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";

```suggestion
    yarnLock = "${finalAttrs.src}/yarn.lock";
```
