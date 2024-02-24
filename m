From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jwcrypto: 1.5.1 -> 1.5.4
Date: Sat, 24 Feb 2024 22:00:57 +0000
Message-ID: <291151.r1899573115@nixpkgs.nixlore.dev>
In-Reply-To: <291151@nixpkgs.nixlore.dev>
References: <291151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291151#pullrequestreview-1899573115
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review happy on Linux x86_64.

Looking at the changes between 1.5.1 and 1.5.4 I do not think this is security related.

https://github.com/latchset/jwcrypto/compare/v1.5.1...v1.5.4

It looks like CVE-2023-6681 was fixed in [1.5.1](https://github.com/latchset/jwcrypto/releases/tag/v1.5.1).
We should backport #277232 to stable.

Result of `nixpkgs-review pr 291151` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_6

  20 packages built:

- authentik
- baserow
- baserow.dist
- netbox (netbox_3_7)
- novnc
- peering-manager
- posteid-seed-extractor
- python311Packages.django-oauth-toolkit
- python311Packages.django-oauth-toolkit.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python311Packages.jwcrypto
- python311Packages.jwcrypto.dist
- python311Packages.websockify
- python311Packages.websockify.dist
- python312Packages.jwcrypto
- python312Packages.jwcrypto.dist
- python312Packages.websockify
- python312Packages.websockify.dist
- tandoor-recipes

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
