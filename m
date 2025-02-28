From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedup-darwin: init at 0.0.6
Date: Fri, 28 Feb 2025 21:34:15 +0000
Message-ID: <385897.rc1976033143@nixpkgs.nixlore.dev>
In-Reply-To: <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
References: <385897@nixpkgs.nixlore.dev> <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385897#discussion_r1976033143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedup-darwin/build-date-fix.patch b/pkgs/by-name/de/dedup-darwin/build-date-fix.patch
> @@ -0,0 +1,18 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -28,8 +28,7 @@ CFLAGS += \
> +     -fno-omit-frame-pointer \
> +     -mtune=generic \
> +     -O \
> +-    '-DVERSION="$(VERSION)"' \
> +-    '-DBUILD_DATE="$(shell date '+%Y%m%d')"'

Maybe we should mock it with 1970-01-01?
