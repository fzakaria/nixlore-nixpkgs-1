From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: 3.08 -> 3.10
Date: Wed, 04 Dec 2024 12:39:24 +0000
Message-ID: <361594.rc1869420054@nixpkgs.nixlore.dev>
In-Reply-To: <361594.patch.351f10f88d73@nixpkgs.nixlore.dev>
References: <361594@nixpkgs.nixlore.dev> <361594.patch.351f10f88d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361594#discussion_r1869420054
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
> @@ -29,15 +29,15 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "gpu-viewer";
> -  version = "3.08";
> +  version = "3.10";
>  
>    format = "other";

```suggestion
  pyproject = false;
```
