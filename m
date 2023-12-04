From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Mon, 04 Dec 2023 09:29:30 +0000
Message-ID: <271476.r1761912092@nixpkgs.nixlore.dev>
In-Reply-To: <271476@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#pullrequestreview-1761912092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one packages fails to build. is this expected?

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- himitsu-firefox

  1 package failed to build:

- hareThirdParty.hare-json

  4 packages built:

- hare
- hare.man
- harec
- himitsu

other than that LGTM. a few nits described inline.
