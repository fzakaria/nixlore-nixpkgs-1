From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Fri, 27 Jun 2025 15:00:50 +0000
Message-ID: <401821.rc2172235899@nixpkgs.nixlore.dev>
In-Reply-To: <401821.rc2171299921@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev> <401821.rc2171299921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#discussion_r2172235899
X-GitHub-Login: RossComputerGuy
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

Gotcha, should we drop the field or change it? If we were to have a user adoption field, it would convey that there's a good amount of people using the platform with nixpkgs. `aarch64-darwin` and `x86_64-linux-gnu` fits that bill. But in the future, it's possible `aarch64-linux` would be as well. Is there a way we could convey the same sort of thing but in a different way?
