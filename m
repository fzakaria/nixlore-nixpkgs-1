From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel-2.3.0: not possible to build using kernel 6.13
Date: Tue, 11 Mar 2025 12:43:21 +0000
Message-ID: <378790.c2714050689@nixpkgs.nixlore.dev>
In-Reply-To: <378790@nixpkgs.nixlore.dev>
References: <378790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378790#issuecomment-2714050689
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ZFS 2.3.0 does not support Kernel 6.13](https://github.com/openzfs/zfs/blob/zfs-2.3.0/META#L9), so neither do we. There is some more information about ZFS Kernel compatibility in [the NixOS wiki](https://wiki.nixos.org/wiki/ZFS).
