From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.4-unstable-2024-05-28 -> 4.9.5
Date: Wed, 26 Jun 2024 18:35:34 +0000
Message-ID: <322688.r2142679739@nixpkgs.nixlore.dev>
In-Reply-To: <322688@nixpkgs.nixlore.dev>
References: <322688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322688#pullrequestreview-2142679739
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source needs to be updated:
```nix
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-UlpNujF2E8H1zcWTen8D29od60pY8FaGueviT0iwupQ=";
```

New dependencies were added, see https://github.com/quickemu-project/quickemu/blob/4.9.5/package.nix#L32-L54.

`fetchpatch2` is no longer in use and can be removed.
