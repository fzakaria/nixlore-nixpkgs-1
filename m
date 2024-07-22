From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-recording: 0.13.1 -> 0.13.2
Date: Mon, 22 Jul 2024 17:33:34 +0000
Message-ID: <329024.c2243471651@nixpkgs.nixlore.dev>
In-Reply-To: <329024@nixpkgs.nixlore.dev>
References: <329024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329024#issuecomment-2243471651
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 329024` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- python311Packages.okta: plain log <https://termbin.com/0wq9>
- python311Packages.pytrends: plain log <https://termbin.com/w8r4>
- python312Packages.okta: plain log <https://termbin.com/7f4y>
- python312Packages.pytrends: plain log <https://termbin.com/u226>

  4 packages failed to build and are new build failures:

- python311Packages.okta.dist: plain log <https://termbin.com/3g6j>
- python311Packages.pytrends.dist: plain log <https://termbin.com/4itf>
- python312Packages.okta.dist: plain log <https://termbin.com/hqym>
- python312Packages.pytrends.dist: plain log <https://termbin.com/fv6r>

14 packages built:

- buku
- buku.dist
- python311Packages.pystac
- python311Packages.pystac.dist
- python311Packages.pytest-recording
- python311Packages.pytest-recording.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python312Packages.pystac
- python312Packages.pystac.dist
- python312Packages.pytest-recording
- python312Packages.pytest-recording.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
