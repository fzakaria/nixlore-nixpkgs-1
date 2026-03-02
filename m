From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 02 Mar 2026 19:45:44 +0000
Message-ID: <385735.rc2874327231@nixpkgs.nixlore.dev>
In-Reply-To: <385735.rc2870578826@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev> <385735.rc2870578826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735#discussion_r2874327231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  util-linux,
> +  xz,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  lib,
> +}:
> +
> +flutter335.buildFlutterApplication rec {

no, please wait #494789
