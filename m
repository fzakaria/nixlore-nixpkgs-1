From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba build hangs/deadlocks for i686-linux
Date: Thu, 15 Feb 2024 16:33:42 +0000
Message-ID: <287339.c1946515222@nixpkgs.nixlore.dev>
In-Reply-To: <287339@nixpkgs.nixlore.dev>
References: <287339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287339#issuecomment-1946515222
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  File: "/nix/store"
    ID: b4f4094d53fa33bf Namelen: 255     Type: ext2/ext3
Block size: 4096       Fundamental block size: 4096
Blocks: Total: 482948529  Free: 349985912  Available: 325435023
Inodes: Total: 122740736  Free: 120683989
```

Ext4 on top of LVM+LUKS
