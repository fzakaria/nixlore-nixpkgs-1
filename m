From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Wed, 20 Nov 2024 21:39:38 +0000
Message-ID: <352617.rc1851015328@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1851015328
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "Mdashdotdashn";
> +    owner = "djdiskmachine";
>      repo = "littlegptracker";
> -    rev = "4aca8cd765e1ad586da62decd019e66cb64b45b8";
> -    sha256 = "0f2ip8z5wxk8fvlw47mczsbcrzh4nh1hgw1fwf5gjrqnzm8v111x";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
