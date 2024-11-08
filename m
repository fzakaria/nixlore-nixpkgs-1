From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-flatland: init at 0-unstable-2024-04-13
Date: Fri, 08 Nov 2024 12:04:53 +0000
Message-ID: <324395.rc1834295616@nixpkgs.nixlore.dev>
In-Reply-To: <324395.patch.5a1e1f65a908@nixpkgs.nixlore.dev>
References: <324395@nixpkgs.nixlore.dev> <324395.patch.5a1e1f65a908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324395#discussion_r1834295616
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stardustxr";
> +    repo = "flatland";
> +    rev = "b3b0f29c4ea1b82c96cf9de507837bf15a5e4c0e";
> +    hash = "sha256-m7c6XpmpTM1URuqMG2KqtaWbL2Vt8vJFJtmvq123BmY=";
> +  };
> +
> +  STARDUST_RES_PREFIXES = "${src}/res";

```suggestion
  env.STARDUST_RES_PREFIXES = "${src}/res";
```
