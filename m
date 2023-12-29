From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resorter: init at 1.0.0
Date: Fri, 29 Dec 2023 15:12:27 +0000
Message-ID: <276569.rc1438297089@nixpkgs.nixlore.dev>
In-Reply-To: <276569.patch.7c7df489c468@nixpkgs.nixlore.dev>
References: <276569@nixpkgs.nixlore.dev> <276569.patch.7c7df489c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276569#discussion_r1438297089
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/resorter/resorter.r b/pkgs/tools/misc/resorter/resorter.r
> @@ -0,0 +1,139 @@
> +#!/usr/bin/Rscript

Why such a huge vendoring inside Nixpkgs?
