From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.33.1 -> 0.34.1
Date: Sun, 26 Nov 2023 18:57:13 +0000
Message-ID: <270207.rc1405460088@nixpkgs.nixlore.dev>
In-Reply-To: <270207.patch.0e6ba9692af4@nixpkgs.nixlore.dev>
References: <270207@nixpkgs.nixlore.dev> <270207.patch.0e6ba9692af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270207#discussion_r1405460088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -1,68 +1,77 @@
> [...]
>  }:
>  
>  let
>    # Compare with https://github.com/draios/sysdig/blob/dev/cmake/modules/falcosecurity-libs.cmake
> -  libsRev = "59fb313475b82f842e9e9bbc1e0e629428c0a4cf";
> -  libsSha256 = "sha256-IjzLbCOpB6EgPDgkGIyg1dNxHfYgU10OLgXrDOPmoTs=";
> +  libsRev = "0.13.1";
> +  libsSha256 = "sha256-UNoXIkFr64Nr0XVAtV4+BMNpCk4w8Dn4waZek/ok4Uk=";

```suggestion
  libsHash = "sha256-UNoXIkFr64Nr0XVAtV4+BMNpCk4w8Dn4waZek/ok4Uk=";
```
nit
