From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] bookstack: 24.05.3 -> 24.05.4
Date: Tue, 10 Dec 2024 18:03:17 +0000
Message-ID: <339492.c2532484066@nixpkgs.nixlore.dev>
In-Reply-To: <339492@nixpkgs.nixlore.dev>
References: <339492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339492#issuecomment-2532484066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 339492`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bookstack

---

The PR title says 24.05.3 -> 24.05.4, the commit says 24.05.2 -> 24.05.4 and the code says 24.02.3 -> 24.05.4 - so a few versions more. Upstream is meanwhile at 24.10.3. Confusing!

Since this is quite late in 24.05 by now (watch out this is a nixos version now, too many 24s...), I think we can just skip backporting this.

Anyone who cares about an up2date bookstack, upgrade to 24.11... and make sure that the version in unstable is kept up2date as well.

If you disagree, feel free to re-open and fix the build.
