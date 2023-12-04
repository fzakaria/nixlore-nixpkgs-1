From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] prefetch-npm-deps: use default value when lockfile has no deps
Date: Mon, 04 Dec 2023 20:49:29 +0000
Message-ID: <271815.c1839452928@nixpkgs.nixlore.dev>
In-Reply-To: <271815@nixpkgs.nixlore.dev>
References: <271815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271815#issuecomment-1839452928
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails for me, macos 12 x86_64

Hmm, I can't replicate this on darwin community builder (macOS 13.6, aarch64 nor rosetta)

Can you check if it already fails similarly on `release-23.05` for you?

If this PR made any changes, it would just be in the FOD output given nothing else (not even lockfile fixup code) was touched, and presumably the FOD hash is matching for you so there would have been no differences
