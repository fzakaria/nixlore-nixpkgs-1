From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] fastcdr: 2.2.1 -> 2.2.2
Date: Sat, 22 Jun 2024 19:24:42 +0000
Message-ID: <321801.r2133914639@nixpkgs.nixlore.dev>
In-Reply-To: <321801@nixpkgs.nixlore.dev>
References: <321801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321801#pullrequestreview-2133914639
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 321801 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- fastcdr
- fastcdr.doc

I requested the backport because it is a patch release and only changes test-related files ([diff](https://github.com/eProsima/Fast-CDR/compare/v2.2.1...v2.2.2)).

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
