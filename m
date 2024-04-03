From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages_5.mivisionx: fix build
Date: Wed, 03 Apr 2024 11:50:31 +0000
Message-ID: <300257.rc1549578975@nixpkgs.nixlore.dev>
In-Reply-To: <300257.patch.48b253cf6e5e@nixpkgs.nixlore.dev>
References: <300257@nixpkgs.nixlore.dev> <300257.patch.48b253cf6e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300257#discussion_r1549578975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/mivisionx/0001-set-__STDC_CONSTANT_MACROS-to-make-rocAL-compile.patch b/pkgs/development/rocm-modules/6/mivisionx/0001-set-__STDC_CONSTANT_MACROS-to-make-rocAL-compile.patch
> @@ -0,0 +1,25 @@
> +From f0e66bd446d44df1d30faaad520613f5fb7f5916 Mon Sep 17 00:00:00 2001

This can also be deduped
