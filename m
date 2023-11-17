From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sourcehut: refactor according to coding standards
Date: Fri, 17 Nov 2023 15:18:53 +0000
Message-ID: <267900.r1737255531@nixpkgs.nixlore.dev>
In-Reply-To: <267900@nixpkgs.nixlore.dev>
References: <267900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267900#pullrequestreview-1737255531
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. 

AFAICS this really just replaces the `with lib;` with appropriate scoped `inherit`s, and otherwise only contains mechanical whitespace changes using `nixpkgs-fmt`. 

Also ran `nix-build -A nixosTests.sourcehut` to be sure; no changes there either.

Reviewed-by: christoph-heiss <christoph-heiss@users.noreply.github.com>
