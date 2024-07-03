From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc: remove licenses.gpl2
Date: Wed, 03 Jul 2024 11:03:47 +0000
Message-ID: <314843.rc1664009708@nixpkgs.nixlore.dev>
In-Reply-To: <314843.patch.9b4703cf1442@nixpkgs.nixlore.dev>
References: <314843@nixpkgs.nixlore.dev> <314843.patch.9b4703cf1442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314843#discussion_r1664009708
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
> @@ -73,7 +73,7 @@ let
>      meta = with lib; {
>        homepage = "https://www.barebox.org";
>        description = "Swiss Army Knive for bare metal";
> -      license = licenses.gpl2;
> +      license = licenses.gpl2Plus;

```suggestion
      license = licenses.gpl2Only;
```

https://git.pengutronix.de/cgit/barebox/tree/COPYING
