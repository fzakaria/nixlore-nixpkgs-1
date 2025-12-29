From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Support mounting images with more than 16 layers (#392421)
Date: Mon, 29 Dec 2025 12:51:16 +0000
Message-ID: <392422.c3696442621@nixpkgs.nixlore.dev>
In-Reply-To: <392422@nixpkgs.nixlore.dev>
References: <392422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392422#issuecomment-3696442621
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried this patch, but unfortunately it does not resolve the issue. The error message just changes to
```
[   11.785484] overlayfs: maximum fs stacking depth exceeded
mount: /tmp/disk/mnt0: wrong fs type, bad option, bad superblock on overlay, missing codepage or helper program, or other error.
       dmesg(1) may have more information after failed mount system call.
[   11.798650] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00002000
```
for me.
