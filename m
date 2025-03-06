From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Thu, 06 Mar 2025 12:02:05 +0000
Message-ID: <386060.c2703651525@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2703651525
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems so:
```
(finished: Waiting for successful exec: nproc | grep '^1$', in 0.51 seconds)
(finished: subtest: container CPU limits can be managed, in 11.41 seconds)
subtest: container CPU limits can be hotplug changed
machine: must succeed: incus config set container-legacy1 limits.cpu 2
(finished: must succeed: incus config set container-legacy1 limits.cpu 2, in 0.35 seconds)
machine: must succeed: sleep 1
(finished: must succeed: sleep 1, in 1.20 seconds)
machine: Waiting for successful exec: nproc | grep '^2$'
(finished: Waiting for successful exec: nproc | grep '^2$', in 0.56 seconds)
(finished: subtest: container CPU limits can be hotplug changed, in 2.11 seconds)
subtest: container memory limits can be managed
machine: must succeed: incus stop container-legacy1
```
