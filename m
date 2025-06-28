From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Sat, 28 Jun 2025 08:39:52 +0000
Message-ID: <401821.rc2173174863@nixpkgs.nixlore.dev>
In-Reply-To: <401821.rc2171299921@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev> <401821.rc2171299921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#discussion_r2173174863
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/platform-support.chapter.md b/doc/using/platform-support.chapter.md
> @@ -1,18 +1,47 @@
> [...]
> +
> +### Tier 4-7 {#sec-platform-tier4-7}
> +
> +Platform Tiers [4 through 7](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-4) indicate varying levels of minimal support going from receiving only limited fixes to platforms with no support, but a path to support.
> +
> +## Breakdown {#sec-platform-breakdown}
> +
> +| Triple                        | Support Tier | Channel Blockers | User Adoption | Hydra Support | Ofborg Support | Bootstrap Tarballs | Cross Compiling Support |

I don't see a good way of doing it at the moment, so I think we should omit it and reconsider it if in future we end up with some better data.
