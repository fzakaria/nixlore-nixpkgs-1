From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 05:34:51 +0000
Message-ID: <276050.rc1451660797@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451648435@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451648435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451660797
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/disable-auto-update.patch
> @@ -1,16 +1,3 @@
> [...]
> -index 3532c23114..25dfcae4c7 100644
> ---- a/bin/internal/shared.sh
> -+++ b/bin/internal/shared.sh
> -@@ -229,8 +229,6 @@ function shared::execute() {
> -     exit 1
> -   fi
> -
> --  upgrade_flutter 7< "$PROG_NAME"

Hmm I'm not sure. But I think deleting it is a good move. 
Though, I don't think this is really related to this PR I think. I just had to edit the patch so I could update to 3.16.7 and I noticed we are never using `internal.sh` anyway.
