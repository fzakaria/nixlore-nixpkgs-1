From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Sun, 20 Oct 2024 20:35:36 +0000
Message-ID: <329653.rc1807938194@nixpkgs.nixlore.dev>
In-Reply-To: <329653.rc1807933965@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev> <329653.rc1807933965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#discussion_r1807938194
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -191,6 +195,9 @@ rustPlatform.buildRustPackage rec {
>      ZED_UPDATE_EXPLANATION = "zed has been installed using nix. Auto-updates have thus been disabled.";

Yeah, hence not an actual review :D  It just caught my eye on the above screenshots
