From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix macOS build
Date: Fri, 10 Nov 2023 10:30:29 +0000
Message-ID: <265716.rc1389219947@nixpkgs.nixlore.dev>
In-Reply-To: <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
References: <265716@nixpkgs.nixlore.dev> <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265716#discussion_r1389219947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
> @@ -51,12 +53,15 @@ stdenv.mkDerivation {
>      mv courbd.ttf    Courier_New_Bold.ttf
>      mv couri.ttf     Courier_New_Italic.ttf
>      mv courbi.ttf    Courier_New_Bold_Italic.ttf
> -    mv georgia.ttf   Georgia.ttf
> +    mv georgia.ttf       Georgia.ttf.tmp
> +    mv Georgia.ttf.tmp   Georgia.ttf

```suggestion
    mv georgia.ttf   Georgia.ttf.tmp
    mv Georgia.ttf.tmp Georgia.ttf
```
