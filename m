From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pysolfc: 2.21.0 -> 3.0.0
Date: Sun, 14 Jul 2024 16:23:39 +0000
Message-ID: <326917.rc1677165108@nixpkgs.nixlore.dev>
In-Reply-To: <326917.patch.6443d5e31f07@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev> <326917.patch.6443d5e31f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917#discussion_r1677165108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysolfc/sources.nix b/pkgs/by-name/py/pysolfc/sources.nix
> @@ -0,0 +1,45 @@
> [...]
> +    self;
> +
> +  music = let
> +    self = {
> +      pname = "pysol-music";
> +      version = "4.50";
> +      src = fetchzip {
> +        url = "mirror://sourceforge/pysolfc/pysol-music-4.50.tar.xz";

```suggestion
        url = "mirror://sourceforge/pysolfc/pysol-music-${version}.tar.xz";
```
