From: "j1nxie" <j1nxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Sat, 23 Mar 2024 04:36:38 +0000
Message-ID: <297152.c2016344837@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#issuecomment-2016344837
X-GitHub-Login: j1nxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> built successfully. looks pretty good!
> 
> it does output to `/sbin` also, maybe that should be deleted in a postInstall hook?

ideally (at least, in my own testing) you probably should invoke `ntfs2btrfs` with `su` permissions, at least with `sudo ntfs2btrfs`, so i'm unsure whether or not i should remove the `/sbin` output.
