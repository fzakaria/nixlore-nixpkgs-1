From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-beta.13 -> 1.1.0-rc.15
Date: Fri, 03 Nov 2023 15:07:54 +0000
Message-ID: <264658.c1792613032@nixpkgs.nixlore.dev>
In-Reply-To: <264658@nixpkgs.nixlore.dev>
References: <264658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264658#issuecomment-1792613032
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both x86_64 and aarch64 tests run successfully me.

The errors from the ofborg failures seem to be:

```
server # [    5.189970] (kanidmd)[846]: kanidm.service: Failed to set up mount namespacing: /run/systemd/mount-rootfs/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-1/nixos/tests/common/acme/server: No such file or directory
server # [    5.192497] (kanidmd)[846]: kanidm.service: Failed at step NAMESPACE spawning /nix/store/wqpcn0626p7a6sgpn2bc3aispsqa90v1-kanidm-1.1.0-rc.15/bin/kanidmd: No such file or directory
```
