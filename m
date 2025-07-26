From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Sat, 26 Jul 2025 15:01:06 +0000
Message-ID: <401821.rc2233026790@nixpkgs.nixlore.dev>
In-Reply-To: <401821.rc2174407162@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev> <401821.rc2174407162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#discussion_r2233026790
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/platform-support.chapter.md b/doc/using/platform-support.chapter.md
> @@ -1,18 +1,47 @@
> [...]
> +
> +## Breakdown {#sec-platform-breakdown}
> +
> +| Triple                        | Support Tier | Channel Blockers | Hydra Support | Ofborg Support | Bootstrap Tarballs | Cross Compiling Support |
> +| ----------------------------- | ------------ | ---------------- | ------------- | -------------- | ------------------ | ----------------------- |
> +| `aarch64-apple-darwin`        | [Tier 2](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-2) | Some | ✔️            | ✔️             | ✔️                 | ❌                      |
> +| `aarch64-linux-gnu`           | [Tier 2](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-2) | Some | ✔️            | ✔️             | ✔️                 | ✔️                      |
> +| `aarch64-linux-musl`          | [Tier 3](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-3) | None | ❌            | ❌             | ✔️                 | ✔️                      |

Ok, I think it's fixed now. I think I didn't to the right column since it goes off the screen and wraps which confused me.
