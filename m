From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_mpv:_clean=E2=80=90ups_and_Darwin_improvement?= =?utf-8?q?s?=
Date: Thu, 24 Oct 2024 17:03:59 +0000
Message-ID: <350674.rc1815415944@nixpkgs.nixlore.dev>
In-Reply-To: <350674.patch.12ce8fdbc6f2@nixpkgs.nixlore.dev>
References: <350674@nixpkgs.nixlore.dev> <350674.patch.12ce8fdbc6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350674#discussion_r1815415944
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -151,18 +111,13 @@ stdenv'.mkDerivation (finalAttrs: {
>      hash = "sha256-BOGh+QBTO7hrHohh+RqjSF8eHQH8jVBPjG/k4eyFaaM=";
>    };
>  
> -  patches = [
> -    # Fix build with Darwin SDK 11
> -    ./0001-fix-darwin-build.patch

Was this file removed from Nixpkgs repo?
