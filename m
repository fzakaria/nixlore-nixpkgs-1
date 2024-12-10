From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] linuxPackages.openafs: Patch for Linux kernel 6.12
Date: Tue, 10 Dec 2024 22:32:06 +0000
Message-ID: <361600.c2533082161@nixpkgs.nixlore.dev>
In-Reply-To: <361600@nixpkgs.nixlore.dev>
References: <361600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361600#issuecomment-2533082161
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther That’s a failure of `linux_latest-libre` itself, not `linuxPackages_latest-libre.openafs`, so it can be ignored for this PR (but probably someone ought to fix it elsewhere).

https://hydra.nixos.org/job/nixos/release-24.05/nixpkgs.linux_latest-libre.x86_64-linux
https://hydra.nixos.org/job/nixos/release-24.11/nixpkgs.linux_latest-libre.x86_64-linux

- #359464
