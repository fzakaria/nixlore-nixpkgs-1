From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] forgejo-lts: 7.0.12 -> 7.0.13, forgejo: 10.0.0 -> 10.0.1
Date: Sat, 08 Feb 2025 21:38:13 +0000
Message-ID: <380461.c2645953375@nixpkgs.nixlore.dev>
In-Reply-To: <380461@nixpkgs.nixlore.dev>
References: <380461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380461#issuecomment-2645953375
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# on x86_64-linux
$ nix-build -A forgejo.tests -A forgejo-lts.tests
/nix/store/4613578z3bkxq0z5qy7508rqmy7m1scl-vm-test-run-forgejo-mysql
/nix/store/yrcnnd7yx59ijg0czrifj0nmgmfd4k7y-vm-test-run-forgejo-postgres
/nix/store/6dfxf1gmazgxi16bnkp6v2jdpy7hv93i-vm-test-run-forgejo-sqlite3
/nix/store/5r8ck35l9k86rckq7f5yzp5lya09zlak-vm-test-run-forgejo-mysql
/nix/store/riwdfwk3szmmsfzsf87a98mnhhhan9d6-vm-test-run-forgejo-postgres
/nix/store/52n4pzm8442gsghwzab0164c8p02axvn-vm-test-run-forgejo-sqlite3
~~~
