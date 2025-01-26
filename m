From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Sun, 26 Jan 2025 14:34:03 +0000
Message-ID: <367406.c2614449835@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2614449835
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  nzportable: openexr is referenced in nzportable's copy of fteqw, but the logs says "OpenExr not found" even on master. So something is wrong with this package build, but it's unrelated to this PR.

@pluiedev as you're listed as maintainer of nzportable, just a heads-up: it declares to use openexr, but [the configure phase of fteqw on master](https://cache.nixos.org/log/d93hggsm8qdp3rqndx17j5m578iq8did-nzp-fteqw-0-unstable-2024-09-11-20-07-31.drv) says it is not found.
