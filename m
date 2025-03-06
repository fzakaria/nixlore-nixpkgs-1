From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Thu, 06 Mar 2025 08:59:22 +0000
Message-ID: <384691.rc1982955748@nixpkgs.nixlore.dev>
In-Reply-To: <384691.r2663777669@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.r2663777669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1982955748
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/fix-displayed-version.patch b/pkgs/applications/networking/mumble/fix-displayed-version.patch
> @@ -0,0 +1,12 @@
> +diff --git a/macx/scripts/osxdist.py b/macx/scripts/osxdist.py
> +index bdc7fcbd2..2114caf37 100755
> +--- a/macx/scripts/osxdist.py
> ++++ b/macx/scripts/osxdist.py

This patchfile is not needed as it's fetched via fetchpatch.
