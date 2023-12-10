From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] python3Packages.wagtail: add patch for CVE-2023-45809
Date: Sun, 10 Dec 2023 13:39:26 +0000
Message-ID: <272146.r1774036001@nixpkgs.nixlore.dev>
In-Reply-To: <272146@nixpkgs.nixlore.dev>
References: <272146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272146#pullrequestreview-1774036001
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures, patch looks fine.

Result of `nixpkgs-review pr 272146` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.wagtail-localize
- python310Packages.wagtail-localize.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist

  8 packages built:

- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-factories.dist
- python310Packages.wagtail.dist
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
