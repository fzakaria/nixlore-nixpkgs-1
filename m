From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resorter: init at 1.0.0
Date: Fri, 29 Dec 2023 22:20:45 +0000
Message-ID: <276569.rc1438430871@nixpkgs.nixlore.dev>
In-Reply-To: <276569.rc1438297089@nixpkgs.nixlore.dev>
References: <276569@nixpkgs.nixlore.dev> <276569.rc1438297089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276569#discussion_r1438430871
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/resorter/resorter.r b/pkgs/tools/misc/resorter/resorter.r
> @@ -0,0 +1,139 @@
> +#!/usr/bin/Rscript

We _could_ instead use [this fork](https://github.com/hiAndrewQuinn/resorter) which is uploaded to GitHub, but I believe it's needlessly complex considering that the tool is unlikely to ever be updated, barring breaking changes to R.

~100 LOC is also really not that large compared to say an NPM or Yarn lockfile.
