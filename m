From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Mon, 11 Dec 2023 20:36:52 +0000
Message-ID: <271476.c1850849504@nixpkgs.nixlore.dev>
In-Reply-To: <271476@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#issuecomment-1850849504
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- himitsu-firefox

  1 package failed to build:

- hareThirdParty.hare-json

  6 packages built:

- hare
- hare.man
- harec
- haredo
- haredo.man
- himitsu

# Notes
- `hareThirdParty.hare-json` is broken due to changes to `hare` stdlib, but it will be fixed by [#272136](https://github.com/NixOS/nixpkgs/pull/272136).
