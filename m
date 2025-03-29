From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.13 -> 6.14
Date: Sat, 29 Mar 2025 11:06:44 +0000
Message-ID: <394021.r2727343112@nixpkgs.nixlore.dev>
In-Reply-To: <394021@nixpkgs.nixlore.dev>
References: <394021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394021#pullrequestreview-2727343112
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/5e5402ecbcb27af32284d4a62553c019a3a49ea6/pkgs#package-updates

##### Reviewed points

Tested after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/5e5402ecbcb27af32284d4a62553c019a3a49ea6):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also:

- [x] The "8 packages failed to build" build fine on my machine.

More: I played around with these commands and couldn't find a problem:

- [x] `mkfs.btrfs`, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promis to do

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
