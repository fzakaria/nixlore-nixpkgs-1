From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Sun, 15 Jun 2025 07:36:43 +0000
Message-ID: <414391.c2973563298@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#issuecomment-2973563298
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's only 12kB, made it unconditional. The ZFS module now includes mount.zfs either in extraUtilsCommands or systemd.extraBin. Also I noticed zdb doesn't get added with boot.initrd.systemd, is that an oversight?
