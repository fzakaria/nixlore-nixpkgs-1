From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiji: 20201104-1356 -> 20240614-2117
Date: Thu, 04 Jul 2024 11:34:11 +0000
Message-ID: <323874.rc1665578442@nixpkgs.nixlore.dev>
In-Reply-To: <323874.patch.9a5f8e3cc965@nixpkgs.nixlore.dev>
References: <323874@nixpkgs.nixlore.dev> <323874.patch.9a5f8e3cc965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323874#discussion_r1665578442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -7,19 +7,21 @@
> [...]
>    pname = "fiji";
> -  version = "20201104-1356";
> +  version = "20240614-2117";
>  
>    src = fetchurl {
> -    url = "https://downloads.imagej.net/${pname}/archive/${version}/${pname}-nojre.tar.gz";
> -    sha256 = "1jv4wjjkpid5spr2nk5xlvq3hg687qx1n5zh8zlw48y1y09c4q7a";
> +    url = "https://downloads.imagej.net/${pname}/archive/${version}/${pname}-nojre.zip";

```suggestion
    url = "https://downloads.imagej.net/fiji/archive/${version}/fiji-nojre.zip";
```
