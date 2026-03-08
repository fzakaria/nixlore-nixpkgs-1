From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/tasks/filesystems/xfs.nix: XFS no longer depends on crc32c module as of Linux v6.14
Date: Sun, 08 Mar 2026 16:39:55 +0000
Message-ID: <403652.c4019471045@nixpkgs.nixlore.dev>
In-Reply-To: <403652@nixpkgs.nixlore.dev>
References: <403652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403652#issuecomment-4019471045
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of efcd42d1bd8755589b48d3b7c24cad5384230b34, `linux_default` is now `linux_6_18`, so people are more likely to hit this.
