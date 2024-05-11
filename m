From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Sat, 11 May 2024 17:00:28 +0000
Message-ID: <307792.rc1597478012@nixpkgs.nixlore.dev>
In-Reply-To: <307792.patch.4c17a9acc7e5@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.patch.4c17a9acc7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597478012
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
> @@ -34,17 +34,18 @@
>  , xkeyboard_config
>  , xorgproto
>  , xtrans
> +, nix-update-script

```suggestion
, unstableGitUpdater
```
