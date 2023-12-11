From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.376 -> 0.377-2
Date: Mon, 11 Dec 2023 11:45:50 +0000
Message-ID: <273405.r1774950875@nixpkgs.nixlore.dev>
In-Reply-To: <273405@nixpkgs.nixlore.dev>
References: <273405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273405#pullrequestreview-1774950875
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Changelog+diff looks good;
- Builds;
- All the files in the same place as before:
```
╰─λ find ./result/ -type f | sort
./result/lib/modprobe.d/dist-blacklist.conf
./result/share/hwdata/iab.txt
./result/share/hwdata/oui.txt
./result/share/hwdata/pci.ids
./result/share/hwdata/pnp.ids
./result/share/hwdata/usb.ids
./result/share/pkgconfig/hwdata.pc
```
```
╰─λ find /nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/ -type f | sort
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/lib/modprobe.d/dist-blacklist.conf
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/hwdata/iab.txt
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/hwdata/oui.txt
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/hwdata/pci.ids
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/hwdata/pnp.ids
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/hwdata/usb.ids
/nix/store/41klxmrw6vl34801nmiff0q9frx3z5n4-hwdata-0.376/share/pkgconfig/hwdata.pc
````

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
