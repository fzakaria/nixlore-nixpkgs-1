From: "sbrow" <sbrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Fri, 02 Oct 2026 18:35:06 +0000
Message-ID: <416320.c5958849643@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5958849643
X-GitHub-Login: sbrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying to @FabianRig 

1. **Nixos Version:** `26.05.20260622.3426825 (Yarara)`

2. How /var and /var/lib are mounted:

```bash
findmnt /var
findmnt /var/lib
findmnt /var/lib/private
# empty (no response)

findmnt /
TARGET SOURCE                                                FSTYPE OPTIONS
/      /dev/mapper/luks-e76f3898-fbf0-479e-9941-52b30d8f6415 ext4   rw,relatime
```

3. I'll have to backup my technitium instance and then flush all memory of it from my computer before attempting that fix. I'll reply later with the result.

Any other information I can provide? Again, this is the first time I've tried installing technitium on my machine. 

my `system.stateVersion` is `22.11` if that makes a difference.

```bash
systemctl --version
systemd 260 (260.2)
