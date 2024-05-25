From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: fix cross compilation
Date: Sat, 25 May 2024 14:27:44 +0000
Message-ID: <314613.c2131290301@nixpkgs.nixlore.dev>
In-Reply-To: <314613@nixpkgs.nixlore.dev>
References: <314613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314613#issuecomment-2131290301
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building `pkgsCross.riscv64.jasper` and `pkgsi686Linux.jasper` (after disabling `libgit2` tests).
