From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] forgejo-lts: 11.0.2 -> 11.0.3
Date: Sat, 12 Jul 2025 01:44:29 +0000
Message-ID: <424428.c3064488476@nixpkgs.nixlore.dev>
In-Reply-To: <424428@nixpkgs.nixlore.dev>
References: <424428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424428#issuecomment-3064488476
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A nixosTests.forgejo-lts --system x86_64-linux
/nix/store/7l6pbmk4cq6xgbaih8yv15f2z984082z-vm-test-run-forgejo-mysql
/nix/store/jq88p48609nfgrpi3cvbgblijyn31clm-vm-test-run-forgejo-postgres
/nix/store/khvhmscvwaxqqlnx9izmz2r10ygbdyyy-vm-test-run-forgejo-sqlite3

# nix-build -A nixosTests.forgejo-lts --system aarch64-linux
/nix/store/54f2z9h1zvgasq0dkfvrg9y9pkway5c4-vm-test-run-forgejo-mysql
/nix/store/8qqx5hdpq01ll3hfa92f5mpwpf19i20r-vm-test-run-forgejo-postgres
/nix/store/2m5m30wp84n1wwy35jq7gyz0jc0hvzk7-vm-test-run-forgejo-sqlite3
~~~
