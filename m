From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libnvme, nvme-cli: 1.4 -> 1.6, 2.4 -> 2.6
Date: Sun, 29 Oct 2023 19:05:24 +0000
Message-ID: <263768.c1784199099@nixpkgs.nixlore.dev>
In-Reply-To: <263768@nixpkgs.nixlore.dev>
References: <263768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263768#issuecomment-1784199099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't evaluate now, as a channel-critical test is broken.  Test:
```
$ nix eval -f nixos/release-combined.nix nixos.tests.boot.uefiUsb.aarch64-linux.outPath
error: Package ‘libhugetlbfs-2.23’ in pkgs/development/libraries/libhugetlbfs/default.nix:44 is marked as broken, refusing to evaluate.
```
