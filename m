From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: fix and enable strictDeps
Date: Fri, 06 Jun 2025 13:13:02 +0000
Message-ID: <413602.r2904884901@nixpkgs.nixlore.dev>
In-Reply-To: <413602@nixpkgs.nixlore.dev>
References: <413602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413602#pullrequestreview-2904884901
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building on x86_64-linux
- [X] pkgs.softhsm
- [X] pkgsCross.riscv64.softhsm
- [X] pkgsCross.riscv64.openssh (on top of staging-next)

openssh now depends on this package: https://github.com/NixOS/nixpkgs/pull/407077

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
