From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Mon, 20 Oct 2025 13:45:24 +0000
Message-ID: <393891.rc2445071228@nixpkgs.nixlore.dev>
In-Reply-To: <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev> <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#discussion_r2445071228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  darwinSupport ? false,

```suggestion
```
