From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: fix build on riscv
Date: Mon, 18 Dec 2023 17:23:47 +0000
Message-ID: <275084.c1861120577@nixpkgs.nixlore.dev>
In-Reply-To: <275084@nixpkgs.nixlore.dev>
References: <275084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275084#issuecomment-1861120577
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao I know this PR. But it don't help with this package. On gcc13 it still fails (tested on master with gcc13Stdenv.mkDerivation)

Indeed, I'm able to reproduce the build failure. Thanks for the fix.
