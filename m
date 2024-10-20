From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Sun, 20 Oct 2024 20:09:39 +0000
Message-ID: <329653.rc1807933965@nixpkgs.nixlore.dev>
In-Reply-To: <329653.patch.1d4e138222bb@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev> <329653.patch.1d4e138222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#discussion_r1807933965
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -191,6 +195,9 @@ rustPlatform.buildRustPackage rec {
>      ZED_UPDATE_EXPLANATION = "zed has been installed using nix. Auto-updates have thus been disabled.";

```suggestion
    ZED_UPDATE_EXPLANATION = "Zed has been installed using Nix. Auto-updates have thus been disabled.";
```
