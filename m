From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 15 Jul 2025 18:17:51 +0000
Message-ID: <371092.c3074856023@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3074856023
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, that's weird. pkgsCross.loongarch64-linux-mlibc.bash built correctly for me, it just coredumps when run (but the package shouldn't fail). Did I mess something up or are you not up-to-date on this PR? Does nixpkgs-review cache PRs?

EDIT: my bad I didn't force-push so it failed
