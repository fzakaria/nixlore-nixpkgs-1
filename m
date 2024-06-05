From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 14:07:50 +0000
Message-ID: <316934.c2150091984@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2150091984
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed evaluation with [SuperSandro2000@02c08fc](https://github.com/SuperSandro2000/nixpkgs/commit/02c08fcc8355c02b639cfc81a5be779aa466f8db) but I didn't test it yet e2e

I reproduced the issue with `nixosTests.initrd-network-ssh`, and confirmed the fix fixes it. Thanks!

@ofborg test initrd-network-ssh
