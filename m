From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.6.0 -> 7.7.0
Date: Sun, 17 Dec 2023 02:45:11 +0000
Message-ID: <272697.rc1428994051@nixpkgs.nixlore.dev>
In-Reply-To: <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
References: <272697@nixpkgs.nixlore.dev> <272697.patch.344d4e77da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272697#discussion_r1428994051
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -32,21 +32,21 @@
> [...]
>  
>    # useing fetchurl or fetchFromGitHub doesn't include the manuals
>    # due to .gitattributes files
>    xyce_src = fetchgit {
>      url = "https://github.com/Xyce/Xyce.git";
>      rev = "Release-${version}";
> -    sha256 = "sha256-HYIzmODMWXBuVRZhcC7LntTysuyXN5A9lb2DeCQQtVw=";
> +    sha256 = "1p5kyha8wxv2gk0lfpi5j7avg7f4cmcpj8s5gm03v255lzrhwj8p";

Please use NAR hashes

```suggestion
    hash = "sha256-SOMETHING";
```
