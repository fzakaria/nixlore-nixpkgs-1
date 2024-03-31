From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xivlauncher-rb: init at 1.0.8.2
Date: Sun, 31 Mar 2024 02:51:10 +0000
Message-ID: <300317.rc1545528660@nixpkgs.nixlore.dev>
In-Reply-To: <300317.patch.0798bc54fa3c@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev> <300317.patch.0798bc54fa3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317#discussion_r1545528660
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
> @@ -1,19 +1,35 @@
>  { lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
>  , copyDesktopItems, makeDesktopItem, makeWrapper
> -, useSteamRun ? true }:
> +, useSteamRun ? true
> +, useGameMode ? false
> +, useRbPatchedLauncher ? false }:

may as well:

```suggestion
, useRbPatchedLauncher ? false
}:
```
