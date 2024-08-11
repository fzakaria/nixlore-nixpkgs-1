From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Sun, 11 Aug 2024 22:53:40 +0000
Message-ID: <333948.rc1713073339@nixpkgs.nixlore.dev>
In-Reply-To: <333948.r2231905228@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.r2231905228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1713073339
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.18/0000-xen-remove-figs-4.18.patch b/pkgs/applications/virtualization/xen/4.18/0000-xen-remove-figs-4.18.patch

I think it would make sense to drop the removal of the `.fig`/`.eps` files from this patch, as it doesn’t affect the build and bloats the Nixpkgs repository. (I don’t suppose it’s being upstreamed via something like GitHub that we could easily `fetchpatch2`, rather than a mailing list or something?)
