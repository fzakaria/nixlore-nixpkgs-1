From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] openssh: 9.3p2 -> 9.6p1
Date: Mon, 25 Dec 2023 02:15:32 +0000
Message-ID: <275587.r1795660172@nixpkgs.nixlore.dev>
In-Reply-To: <275587@nixpkgs.nixlore.dev>
References: <275587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275587#pullrequestreview-1795660172
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` reveals no new failures, macos 12 x86_64, nixos x86_64. `passthru.tests` pass. `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants build.

Normally I'd probably argue we should be patching this instead because a 9.3 -> 9.6 jump is pretty big, but in this case I think we'd have trouble getting the patch ready before 23.05 goes EOL :shrug:

Reviewed-by: risicle <risicle@users.noreply.github.com>
