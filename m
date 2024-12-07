From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.14.0-2 -> 1.15.2-2
Date: Sat, 07 Dec 2024 08:19:06 +0000
Message-ID: <362693.rc1874368123@nixpkgs.nixlore.dev>
In-Reply-To: <362693.patch.d4b041324639@nixpkgs.nixlore.dev>
References: <362693@nixpkgs.nixlore.dev> <362693.patch.d4b041324639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362693#discussion_r1874368123
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -2,21 +2,21 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  electron_30,
> +  electron_33,

```suggestion
  electron,
```
