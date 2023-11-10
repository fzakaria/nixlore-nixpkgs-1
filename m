From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] encfs,grass,mayavi,aggdraw,vorbis-tools: fix builds on staging-next
Date: Fri, 10 Nov 2023 17:42:23 +0000
Message-ID: <266681.rc1389698667@nixpkgs.nixlore.dev>
In-Reply-To: <266681.patch.58f06c41b583@nixpkgs.nixlore.dev>
References: <266681@nixpkgs.nixlore.dev> <266681.patch.58f06c41b583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266681#discussion_r1389698667
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/clang-integer-conversion.patch b/pkgs/applications/gis/grass/clang-integer-conversion.patch
> @@ -0,0 +1,21 @@
> +diff -ur a/db/drivers/mysql/db.c b/db/drivers/mysql/db.c

Who is the author of this patch ?
