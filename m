From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Drop infinisil as maintainer from most packages
Date: Tue, 09 Apr 2024 19:40:24 +0000
Message-ID: <302858.rc1558194694@nixpkgs.nixlore.dev>
In-Reply-To: <302858.patch.ea5dfeab93c1@nixpkgs.nixlore.dev>
References: <302858@nixpkgs.nixlore.dev> <302858.patch.ea5dfeab93c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302858#discussion_r1558194694
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ideviceinstaller/default.nix b/pkgs/tools/misc/ideviceinstaller/default.nix
> @@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ aristid infinisil ];
> +    maintainers = [ aristid ];

```suggestion
    maintainers = with maintainers; [ aristid ];
```
