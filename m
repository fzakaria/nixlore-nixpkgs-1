From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.color: 0.2.0 -> 0.3.0
Date: Mon, 03 Feb 2025 06:07:17 +0000
Message-ID: <378550.rc1938824774@nixpkgs.nixlore.dev>
In-Reply-To: <378550.patch.1d6fc3e0b79b@nixpkgs.nixlore.dev>
References: <378550@nixpkgs.nixlore.dev> <378550.patch.1d6fc3e0b79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378550#discussion_r1938824774
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
> @@ -1,30 +1,36 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "color";
> -  version = "0.2.0";
> +  version = "0.3.0";
>  
>    useDune2 = true;

```suggestion
```

Don’t forget to remove this line.
