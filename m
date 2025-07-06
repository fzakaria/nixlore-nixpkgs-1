From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnethack: 5.3.2 -> 6.0.14
Date: Sun, 06 Jul 2025 15:09:51 +0000
Message-ID: <415119.c3041937269@nixpkgs.nixlore.dev>
In-Reply-To: <415119@nixpkgs.nixlore.dev>
References: <415119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415119#issuecomment-3041937269
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled Autoconf test for `col` binary which is only used for generating documentation (not enabled). The binary is Linux-specific and therefore not present in `util-linux` when installed on Darwin. It builds correctly now.
