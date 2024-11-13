From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Wed, 13 Nov 2024 16:25:45 +0000
Message-ID: <354823.c2474107627@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2474107627
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately there is none [1]. [1]: https://github.com/lukasschwab/arxiv.py/branches/all

Understood, but if one were to be added in the future it would not be clear what `rev` would refer to. The derivation could break in the admittedly unlikely case that the branch and the tag were not on the same commit.

Specifying `refs/tags/...` is more precise, and leaves the derivation safe against such a change
