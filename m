From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicate Package: neocities & neocities-cli
Date: Sat, 27 Jul 2024 04:23:24 +0000
Message-ID: <330321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330321
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure how it happened, however we have 2 copies of the Neocities CLI: One from #250985, and another from #290514. After formatting the nix files in each, the only differences are:
- Description
- Maintainers
- Platforms (`neocities-cli` lists `platforms.unix`)
- Gemfile lock platform/bundled-with version (`neocities` is bundled-with `2.1.4`, `neocities-cli` has `x86_64-linux` added as a platform and is bundled-with  `2.5.5`)

`neocities` is older, while `neocities-cli` is newer and slightly more complete, as it seems.

One should be removed, with the other aliased to it.

### Notify maintainers

CC @dawoox as the maintainer of the other Neocities package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330321
