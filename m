From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.forgejo{,-lts}: migrate to runTest
Date: Tue, 25 Mar 2025 11:55:18 +0000
Message-ID: <392797.r2713444517@nixpkgs.nixlore.dev>
In-Reply-To: <392797@nixpkgs.nixlore.dev>
References: <392797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392797#pullrequestreview-2713444517
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

x86
```
➜ nom-build -A forgejo-lts.passthru.tests -A forgejo.passthru.tests
Finished at 07:54:42 after 38s
/nix/store/srxn3afs7hlrky1nx2scgblib50l8rbq-vm-test-run-forgejo-mysql
/nix/store/95n6qmakasiiwzc971sjwib6r1l2m9sy-vm-test-run-forgejo-postgres
/nix/store/09rxvh866mi1hpb1378ivsxpxsb76mxx-vm-test-run-forgejo-sqlite3
/nix/store/c2vbqlzxqs9861j8qa6f7zjqqi7r808c-vm-test-run-forgejo-mysql
/nix/store/y5zzzgkpvb370fg1x5jgwqqyxff9mrvm-vm-test-run-forgejo-postgres
/nix/store/pnkhxpks06vy9jyr93i3r8kxkm95fyhm-vm-test-run-forgejo-sqlite3
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
