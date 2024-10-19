From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Sat, 19 Oct 2024 21:06:48 +0000
Message-ID: <329653.rc1807477511@nixpkgs.nixlore.dev>
In-Reply-To: <329653.patch.1d4e138222bb@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev> <329653.patch.1d4e138222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#discussion_r1807477511
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -93,14 +95,23 @@ rustPlatform.buildRustPackage rec {
>      repo = "zed";
>      rev = "refs/tags/v${version}";
>      hash = "sha256-xtSdlzj1AxhJN4aXLJ+Oy51LX4QduLwcuCfK42kthvE=";
> -    fetchSubmodules = true;

This seems to have become obsolete for a while now for the Zed repository, so I disabled fetching submodules, but correct me if I'm wrong.
