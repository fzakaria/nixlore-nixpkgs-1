From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Sat, 20 Jul 2024 05:52:56 +0000
Message-ID: <297340.c2240939864@nixpkgs.nixlore.dev>
In-Reply-To: <297340@nixpkgs.nixlore.dev>
References: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340#issuecomment-2240939864
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: bisection indicates that the first bad commit is [e8967b61](https://gitlab.com/qemu-project/qemu/-/commit/e8967b6152b2b1fd953943ad03189d8a8b7f637b), problem remains as of nixpkgs commit 82cbb284d39164690797fdf721070c54b6719a28 (QEMU 9.0.2).
