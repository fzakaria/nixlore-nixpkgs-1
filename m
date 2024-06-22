From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wootility: implement `NIXOS_OZONE_WL` and add `.desktop` file
Date: Sat, 22 Jun 2024 08:03:59 +0000
Message-ID: <321659.rc1649598306@nixpkgs.nixlore.dev>
In-Reply-To: <321659.patch.7663ec0316c8@nixpkgs.nixlore.dev>
References: <321659@nixpkgs.nixlore.dev> <321659.patch.7663ec0316c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321659#discussion_r1649598306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
> @@ -32,7 +47,7 @@ appimageTools.wrapType2 rec {
>      description = "Customization and management software for Wooting keyboards";
>      platforms = [ "x86_64-linux" ];
>      license = "unknown";

```suggestion
    license = licenses.unfree;
```
