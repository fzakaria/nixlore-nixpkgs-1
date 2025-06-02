From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.0 -> 1.84.1
Date: Mon, 02 Jun 2025 14:03:48 +0000
Message-ID: <412896.c2930889122@nixpkgs.nixlore.dev>
In-Reply-To: <412896@nixpkgs.nixlore.dev>
References: <412896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412896#issuecomment-2930889122
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a weird test failure on rebuild after this update 

```
       > --- FAIL: TestXDP (0.03s)
       >     xdp_linux_test.go:964: error constructing STUN server: error loading XDP program: field XdpProgFunc: program xdp_prog_func: map counters_map: map create: open /sys/devices/system/cpu/possible: no such file or directory
```
