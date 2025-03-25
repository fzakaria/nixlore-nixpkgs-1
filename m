From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenpower: added patch for amd_pci_dev_to_node_id
Date: Tue, 25 Mar 2025 17:28:45 +0000
Message-ID: <393127.c2752022275@nixpkgs.nixlore.dev>
In-Reply-To: <393127@nixpkgs.nixlore.dev>
References: <393127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393127#issuecomment-2752022275
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k10temp now has a some support for ryzen, at least my r9 5900x
 
```
k10temp-pci-00c3
Adapter: PCI adapter
Tctl:         +50.4°C
Tccd1:        +51.0°C
Tccd2:        +41.5°C
```

vs

```
zenpower-pci-00c3
Adapter: PCI adapter
SVI2_Core:     1.45 V
SVI2_SoC:      1.08 V
Tdie:         +52.5°C  (high = +95.0°C)
Tctl:         +52.5°C
Tccd1:        +52.5°C
Tccd2:        +36.2°C
SVI2_P_Core:  37.26 W
SVI2_P_SoC:   16.24 W
SVI2_C_Core:  24.38 A
SVI2_C_SoC:   15.01 A
```
