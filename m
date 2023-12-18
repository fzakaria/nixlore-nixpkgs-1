From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: fix build on riscv
Date: Mon, 18 Dec 2023 17:00:00 +0000
Message-ID: <275084.c1861061516@nixpkgs.nixlore.dev>
In-Reply-To: <275084@nixpkgs.nixlore.dev>
References: <275084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275084#issuecomment-1861061516
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I know this PR. But it don't help with this package. On gcc13 it still fails (tested on master with gcc13Stdenv.mkDerivation)
