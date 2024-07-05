From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Fri, 05 Jul 2024 02:36:29 +0000
Message-ID: <324637.rc1666171283@nixpkgs.nixlore.dev>
In-Reply-To: <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.patch.be9a31666067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1666171283
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  openssl,
> +  wayland,
> +  libxkbcommon,
> +  libGL,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "surfer";
> +  version = "v0.2.0";

```suggestion
  version = "0.2.0";
```

from the [contributing guidelines](https://github.com/NixOS/nixpkgs/tree/665394853091a08d679eb0c166900cb4f57a5bf5/pkgs#package-naming)

> There are a few naming guidelines:
>
> - The pname attribute should be identical to the upstream package name.
>
> - The pname and the version attribute must not contain uppercase letters — e.g., "mplayer" instead of "MPlayer".
>
> - ***The version attribute must start with a digit e.g., "0.3.1rc2".***
