From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/k3s: can't run tests: error: 'k3s_1_24' has been removed from nixpkgs as it has reached end of life
Date: Tue, 09 Apr 2024 18:30:48 +0000
Message-ID: <302883.c2045839612@nixpkgs.nixlore.dev>
In-Reply-To: <302883@nixpkgs.nixlore.dev>
References: <302883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302883#issuecomment-2045839612
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the problem you mention.

It doesn't trigger when running tests as:
> nix build .#k3s.passthru.tests.single-node .#k3s.passthru.tests.multi-node .#k3s.passthru.tests.etcd
