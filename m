From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-enhanced: add support for tracker whitelist
Date: Thu, 01 May 2025 20:36:38 +0000
Message-ID: <389171.rc2070773814@nixpkgs.nixlore.dev>
In-Reply-To: <389171.patch.4e9e1f1cce5d@nixpkgs.nixlore.dev>
References: <389171@nixpkgs.nixlore.dev> <389171.patch.4e9e1f1cce5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389171#discussion_r2070773814
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
> @@ -1,8 +1,9 @@
>  {
> -  lib,
> +  clientWhitelist ? true,

```suggestion
  spoofClientNameForWhitelists ? true,
```
