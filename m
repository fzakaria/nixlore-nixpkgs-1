From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: do not auto-import pools marked noauto
Date: Fri, 13 Dec 2024 18:58:48 +0000
Message-ID: <352391.c2542066673@nixpkgs.nixlore.dev>
In-Reply-To: <352391@nixpkgs.nixlore.dev>
References: <352391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352391#issuecomment-2542066673
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked, one commit before it works, after merge of this PR it doesn't.

That's my configuration: https://github.com/surfaceflinger/flake/blob/master/hosts/blahaj/storage.nix
I don't have any pool from `boot.zfs.extraPools` in `fileSystems.` because I prefer mountpoint from zfs props and I do this instead: https://github.com/surfaceflinger/flake/blob/master/modules/nixos/common/zfs.nix


>This change has only hit nixos-unstable-small, so I suspect it is unrelated.

I often rebuild from master
