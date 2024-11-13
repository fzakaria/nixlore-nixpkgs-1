From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: refactor k3s multi node test
Date: Wed, 13 Nov 2024 15:18:22 +0000
Message-ID: <355230.r2433570534@nixpkgs.nixlore.dev>
In-Reply-To: <355230@nixpkgs.nixlore.dev>
References: <355230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355230#pullrequestreview-2433570534
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package fix is important [for avoiding duplication of K3s versions]. ~~I think, this should be merged.~~ (after figuring out what went wrong for RPi4?)

Since I approved I verified, that this PR causes a failure in `aarch64-rpi4`:

- 4dd7c2fe6a8813f2b71ee8d9509baa9f77096f37 : nixos/k3s: use same k3s package in multi-node test
  - builds fine!

- 689c556b393bb3b3e453db01889c7131debcec91 nixos/k3s: refactor multi-node test
  - Errors as: [vm-test-run-k3s-1.31.1+k3s1-multi-node.err.log](https://github.com/user-attachments/files/17756356/vm-test-run-k3s-1.31.1%2Bk3s1-multi-node.err.log)

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
