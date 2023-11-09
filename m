From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Thu, 09 Nov 2023 12:36:22 +0000
Message-ID: <266456.c1803751543@nixpkgs.nixlore.dev>
In-Reply-To: <266456@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#issuecomment-1803751543
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nixpkgs-review rev HEAD`:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- himitsu-firefox

  1 package failed to build:

- himitsu

  2 packages built:

- harePackages.hare
- harePackages.harec

The `himitsu` package fails to build because of some changes to Hare's `stdlib`; when updated to [0.4](https://git.sr.ht/~sircmpwn/himitsu/refs/0.4), It will work again.
