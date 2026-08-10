From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Mon, 10 Aug 2026 01:51:28 +0000
Message-ID: <333900.c5235047119@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-5235047119
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about adding a smart default (i.e. `sourceSuffix ? lib.isDerivation attrs`), but found multiple usages of `srcOnly` in nixpkgs that would be affected by that. LMK if you think it makes sense to add this change to this PR.

For now the potentially breaking changes are kept in a separate branch, see [`src-only-suffix-v2`](https://github.com/NixOS/nixpkgs/compare/master...magistau:nixpkgs:src-only-suffix-v2).
