From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 27 Mar 2025 03:45:56 +0000
Message-ID: <393359.c2756533741@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2756533741
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Xen Team has decided to skip this release due to unresolved issues on multiple PRs. Everything has been scheduled for 25.11.
<del>

### Xen Project Hypervisor

For the [**Xen Project Hypervisor**](https://nixos.org/community/teams/xen), we'd like to get the following pull requests merged before the freeze.
- #363388 | A module refactor that I'd like to see merged before 25.05 so we don't have to support the old module for long.
- #374753 | Allows NixOS users to use `PvhGrub2`, which is essential for any distribution of Xen.

There's also the main `4.19.1 -> 4.20.0` update, but we've hit an upstream regression with `xen.efi`, and we're investigating how to solve it. Should be fixed in the coming days, hopefully.
- #373294

</del>
