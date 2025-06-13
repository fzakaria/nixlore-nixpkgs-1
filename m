From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix loongarch64-linux build
Date: Fri, 13 Jun 2025 06:32:30 +0000
Message-ID: <415486.c2969226679@nixpkgs.nixlore.dev>
In-Reply-To: <415486@nixpkgs.nixlore.dev>
References: <415486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415486#issuecomment-2969226679
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I can not replicate the build failure that requires `--no-relax` to be set, but I can also only test using `pkgsCross.loongarch64-linux.lkl`. Maybe a full system configuration looks different.
