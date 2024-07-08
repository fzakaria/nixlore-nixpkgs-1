From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 12:42:36 +0000
Message-ID: <325128.c2213974634@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2213974634
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg called me to review this, since the package I maintain was touched by it.

Let's go:

1. Mere migration to by-name is OK to me. I would do this myself, however this was discouraged.
2. Migration plus modernization (remove nested with) is OK too.
3. `nixfmt-rfc-style` I am a bit reticent, since it can generate noisy patches.
    Further, many people hate to review PRs with reformatting.

> Some derivations also urgently need maintenance updates, which I'd rather get out of the way while I am already here.

This should be made on a per package basis, not as part of a treewide PR.
