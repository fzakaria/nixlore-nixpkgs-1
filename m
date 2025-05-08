From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Thu, 08 May 2025 22:29:22 +0000
Message-ID: <282148.c2864572155@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-2864572155
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello from the future!

This PR dropped `mozc`'s dependency on `zinnia` and `tegaki-zinnia-japanese`.
AFAICT both packages [were added to nixpkgs](https://github.com/NixOS/nixpkgs/pull/7104) by @gebner alongside `mozc` because it depended on it at the time.

Both of those packages have become leaf packages after this PR.

Is anyone against dropping them?

None of the two nix packages seem to have any other usages in public github repos, according to github search.

---
Note: I discovered these packages after seeing that `zinnia`'s build was [failing on clang](https://hydra.nixos.org/build/296515810).
There is a pretty easy fix, though, so we could just apply that, instead of dropping the package.
