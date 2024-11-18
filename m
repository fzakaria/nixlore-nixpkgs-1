From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: split man page packages back out; lib/systems: use execline from a bootstrap package set
Date: Mon, 18 Nov 2024 15:39:17 +0000
Message-ID: <356979.c2483406653@nixpkgs.nixlore.dev>
In-Reply-To: <356979@nixpkgs.nixlore.dev>
References: <356979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356979#issuecomment-2483406653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to fix an eval error, whoops.

FWIW, moving back to just having a tiny vendored C program as in the original state of https://github.com/NixOS/nixpkgs/pull/324071 would also solve the underlying issue here and avoid us having to optimize `execline` for closure size.
