From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Wed, 29 Nov 2023 23:26:34 +0000
Message-ID: <269686.rc1409985846@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.2800d2f67154@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.2800d2f67154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1409985846
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/add-cmake.patch b/pkgs/applications/graphics/qcustomplot/add-cmake.patch
> @@ -0,0 +1,146 @@
> +Borrowed with love from Debian: https://salsa.debian.org/science-team/qcustomplot/-/blob/master/debian/patches/01_add_CMake_config_material.patch

Why?

And why not to `fetchpatch` this patch instead of vendoring it?
