From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] odoo: fix tests and update
Date: Wed, 25 Sep 2024 09:13:46 +0000
Message-ID: <344173.c2373516801@nixpkgs.nixlore.dev>
In-Reply-To: <344173@nixpkgs.nixlore.dev>
References: <344173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344173#issuecomment-2373516801
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if any functionality breaks in odoo during runtime due to the changes I made in odoo15 and odoo16. can someone who uses odoo test the binaries/service are working and have no obvious regressions? @mkg20001 @siriobalmelli  ?

the basic nixos tests pass for all versions.
```shell
$ echo nixosTests.odoo{,15,16} | xargs -n1 nix-build --no-out-link -A
/nix/store/q07i71157l7v00bq51rb4acilx334hip-vm-test-run-odoo
/nix/store/1rh0y82rxf27cwifily41h018bq93hkb-vm-test-run-odoo
/nix/store/mkdr4w9wmv4zccbvwzggp8j7067mzsbl-vm-test-run-odoo
```
