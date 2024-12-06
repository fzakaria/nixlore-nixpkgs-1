From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-12-05
Date: Fri, 06 Dec 2024 16:22:04 +0000
Message-ID: <362160.c2523666653@nixpkgs.nixlore.dev>
In-Reply-To: <362160@nixpkgs.nixlore.dev>
References: <362160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362160#issuecomment-2523666653
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acknowledged. For what it's worth, those tests pass on 6.12.2.

```
$ git checkout 867db1d91e417f9a95f0d8af779dbb576f498d0f
$ nix-build -A nixosTests.kernel-generic.linux_6_12
/nix/store/f5n9l79jj3r3ig5zwrxl6kjs13prdvpl-vm-test-run-kernel-6.12.2
```
