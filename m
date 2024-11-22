From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.388 -> 0.389
Date: Fri, 22 Nov 2024 13:45:06 +0000
Message-ID: <354153.r2454492418@nixpkgs.nixlore.dev>
In-Reply-To: <354153@nixpkgs.nixlore.dev>
References: <354153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354153#pullrequestreview-2454492418
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked over `5083ec / nixpkgs-unstable`, it built successfully, file comparison:

Current 0.388
```
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/lib/modprobe.d/dist-blacklist.conf
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/hwdata/iab.txt
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/hwdata/oui.txt
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/hwdata/pci.ids
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/hwdata/pnp.ids
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/hwdata/usb.ids
/nix/store/83jfx0n00vjf50f2nh190j0bml92ycs2-hwdata-0.388/share/pkgconfig/hwdata.pc
```

New 0.389:
```
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/lib/modprobe.d/dist-blacklist.conf
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/hwdata/iab.txt
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/hwdata/oui.txt
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/hwdata/pci.ids
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/hwdata/pnp.ids
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/hwdata/usb.ids
/nix/store/hx92x8r8aq49z2w4s2p42dw5bq6agi6m-hwdata-0.389/share/pkgconfig/hwdata.pc
```

Nothing unusual in the build logs.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
