From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] python311Packages.jwcrypto: add patch for CVE-2024-28102
Date: Sun, 14 Apr 2024 09:50:42 +0000
Message-ID: <303896.r1999533372@nixpkgs.nixlore.dev>
In-Reply-To: <303896@nixpkgs.nixlore.dev>
References: <303896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303896#pullrequestreview-1999533372
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good, no new build failures.

Result of `nixpkgs-review pr 303896` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_5

  2 packages failed to build:

- baserow
- baserow.dist

  21 packages built:

- netbox (netbox_3_6)
- novnc
- peering-manager
- posteid-seed-extractor
- python310Packages.django-oauth-toolkit
- python310Packages.django-oauth-toolkit.dist
- python310Packages.drf-spectacular
- python310Packages.drf-spectacular.dist
- python310Packages.jwcrypto
- python310Packages.jwcrypto.dist
- python310Packages.websockify
- python310Packages.websockify.dist
- python311Packages.django-oauth-toolkit
- python311Packages.django-oauth-toolkit.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python311Packages.jwcrypto
- python311Packages.jwcrypto.dist
- python311Packages.websockify
- python311Packages.websockify.dist
- tandoor-recipes

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
