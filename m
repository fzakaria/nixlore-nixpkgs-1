From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.4.0 -> 2.4.1
Date: Wed, 29 Nov 2023 10:08:58 +0000
Message-ID: <270856.r1754894400@nixpkgs.nixlore.dev>
In-Reply-To: <270856@nixpkgs.nixlore.dev>
References: <270856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270856#pullrequestreview-1754894400
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests check out!

#### aarch64-linux
```
/nix/store/p9yg5xd7xsv1n61ymd5mlqy4y7s15n65-vm-test-run-kea
/nix/store/idz4mgxjd3pfjy7rwilbfcwfw1wmpk9k-vm-test-run-useDHCP-by-default-Networking-Networkd
/nix/store/hbgkmmbzqm5137kky83bqk0a2wpw34xx-vm-test-run-OneInterfaceDHCP-Networking-Networkd
/nix/store/hvilwr4vyx0wvs9ciyg1p0jizsnixpqi-vm-test-run-SimpleDHCP-Networking-Networkd
/nix/store/6awv8sf0a4rcl8smas1rrqsywsvvrhhp-vm-test-run-useDHCP-by-default-Networking-Scripted
/nix/store/988sjq9bfy5x07j7g0a0kqmwq29lxg0n-vm-test-run-OneInterfaceDHCP-Networking-Scripted
/nix/store/5jjdk5b7w85pp1sr7g8lrny8qddwsxz6-vm-test-run-SimpleDHCP-Networking-Scripted
/nix/store/j4zc60qaxp5wpfgvwj1ylfl8mcxvp5pc-vm-test-run-systemd-networkd-ipv6-prefix-delegation
/nix/store/a59vxypjwb9jxip9ny0lhv58fdff9pks-vm-test-run-prometheus-kea-exporter
```

#### x86_64-linux
```
/nix/store/22hnl009nnszgy9203hyj4yz71457d4p-vm-test-run-kea
/nix/store/3gd0gx832xinlq4q9vkv5id7kfnrnif0-vm-test-run-useDHCP-by-default-Networking-Networkd
/nix/store/dvdfs1ilcws5askwvx8z8b5wky81gwhp-vm-test-run-OneInterfaceDHCP-Networking-Networkd
/nix/store/6di40r5s0mh3j27b5nba2z2c30hgqk7w-vm-test-run-SimpleDHCP-Networking-Networkd
/nix/store/xrspk0bkjxd6vbrfv4jy9rmvjvv22pxw-vm-test-run-useDHCP-by-default-Networking-Scripted
/nix/store/s0xx4nrcgkbvl6y1iiipqxix86vznw6s-vm-test-run-OneInterfaceDHCP-Networking-Scripted
/nix/store/5as12cl90yhizrzdsji8ls7ix5izp6i7-vm-test-run-SimpleDHCP-Networking-Scripted
/nix/store/61r8x8bqjsf56wrpx9j4x2vz5q4yxhx0-vm-test-run-systemd-networkd-ipv6-prefix-delegation
/nix/store/a16ijdcdq7wpk5zr47c57a0jhv9nb9vy-vm-test-run-prometheus-kea-exporter
```

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
