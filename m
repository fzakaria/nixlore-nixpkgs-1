From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epic: 2.0.1 -> 3.0
Date: Fri, 18 Oct 2024 14:27:05 +0000
Message-ID: <349535.rc1806598861@nixpkgs.nixlore.dev>
In-Reply-To: <349535.patch.23142ecd11ac@nixpkgs.nixlore.dev>
References: <349535@nixpkgs.nixlore.dev> <349535.patch.23142ecd11ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349535#discussion_r1806598861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic5/package.nix b/pkgs/by-name/ep/epic5/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "3.0";
> +
> +  src = fetchurl {
> +    url = "http://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/epic5-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-ltRzUME6PZkBnaDmoEsMf4Datt26WQvMZ527iswXeaE=";
> +  };
> +
> +  # Darwin needs libiconv, tcl; while Linux build don't

```suggestion
```
that comment just describes the code with no extra information, so we don't need it
