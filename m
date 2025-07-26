From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update platform support
Date: Sat, 26 Jul 2025 10:53:39 +0000
Message-ID: <401821.rc2232842707@nixpkgs.nixlore.dev>
In-Reply-To: <401821.rc2174407162@nixpkgs.nixlore.dev>
References: <401821@nixpkgs.nixlore.dev> <401821.rc2174407162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401821#discussion_r2232842707
X-GitHub-Login: alyssais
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

> It's just I didn't know that you could build a full system without cross for musl.

Native vs. cross isn't really an issue for musl — in fact native probably works slightly better.  There are a couple of blockers that get in the way of building a full NixOS system, but this document isn't about NixOS.

> I don't remember what other thing was changed, what was it?

Not sure what this means.
