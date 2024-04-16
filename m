From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitg: 41 -> 44
Date: Tue, 16 Apr 2024 10:52:38 +0000
Message-ID: <301869.c2058802751@nixpkgs.nixlore.dev>
In-Reply-To: <301869@nixpkgs.nixlore.dev>
References: <301869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301869#issuecomment-2058802751
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is missing `gvfs` as a dep, or possibly is a side effect of me running it on my gnome 46 system and it doesn't like newer gvfs.

```
/nix/store/39vd62yh0j8zgrm20f9rv2mwynq7gs0j-gvfs-1.54.0/lib/gvfs/libgvfscommon.so: undefined symbol: g_once_init_leave_pointer
Failed to load module: /nix/store/39vd62yh0j8zgrm20f9rv2mwynq7gs0j-gvfs-1.54.0/lib/gio/modules/libgvfsdbus.so
```
