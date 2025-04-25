From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirreldisk: Fix displaying of results
Date: Fri, 25 Apr 2025 21:18:09 +0000
Message-ID: <392876.r2795295862@nixpkgs.nixlore.dev>
In-Reply-To: <392876@nixpkgs.nixlore.dev>
References: <392876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392876#pullrequestreview-2795295862
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The json change was just field rename, I've opened PR upstream that fixes this: https://github.com/adileo/squirreldisk/pull/47. ~You can add it as a patch to `frontent-build` to fix it with~

EDIT: Please vendor it instead, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches

```nix
    patches = [
      (fetchpatch {
        url = "https://github.com/adileo/squirreldisk/commit/cacf3fca9a2e4b5b56b983a4a08ee0ecd2d79645.patch";
        hash = "sha256-ft7Ym6bWmmMvtwUjFkcQZA1JgoRshV9a38JdQodnq2c=";
      })
    ];
```
