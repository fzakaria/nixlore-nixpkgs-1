From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_mpv:_clean=E2=80=90ups_and_Darwin_improvement?= =?utf-8?q?s?=
Date: Thu, 24 Oct 2024 17:08:13 +0000
Message-ID: <350674.rc1815425026@nixpkgs.nixlore.dev>
In-Reply-To: <350674.rc1815415944@nixpkgs.nixlore.dev>
References: <350674@nixpkgs.nixlore.dev> <350674.rc1815415944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350674#discussion_r1815425026
X-GitHub-Login: emilazy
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

I intended to, but it’s possible it got lost in rebasing. Will open a PR soon if nobody beats me to it (currently racing against time for the 24.11 freeze).
