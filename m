From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-browser: init at 0.3.1
Date: Mon, 18 Nov 2024 21:11:37 +0000
Message-ID: <348387.c2484139247@nixpkgs.nixlore.dev>
In-Reply-To: <348387@nixpkgs.nixlore.dev>
References: <348387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348387#issuecomment-2484139247
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, still getting the same thing on run-time, so i wonder if that's on me.

fwiw, `lshw` describes my GPU as follows (as the error mentioned that):

```
           *-display
                product: amdgpudrmfb
                physical id: 0
                bus info: pci@0000:04:00.0
                logical name: /dev/fb0
                version: c5
                width: 64 bits
                clock: 33MHz
                capabilities: bus_master cap_list fb
                configuration: depth=32 driver=amdgpu latency=0 resolution=1920,1200
                resources: iomemory:fc0-fbf iomemory:fc0-fbf irq:48 memory:fce0000000-fcefffffff memory:fcf0000000-fcf01fffff ioport:1000(size=256) memory:d0300000-d037ffff
```
