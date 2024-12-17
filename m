From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 1.3.1 -> 1.4.0
Date: Tue, 17 Dec 2024 14:42:56 +0000
Message-ID: <365556.c2548642177@nixpkgs.nixlore.dev>
In-Reply-To: <365556@nixpkgs.nixlore.dev>
References: <365556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365556#issuecomment-2548642177
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

```
[root@sin0:~]# ntp-ctl status
Synchronization status:
Dispersion: 0.000700s, Delay: 0.003373s
Stratum: 4

Sources:
0.nixos.pool.ntp.org:123/162.159.200.1:123 (3): +0.000057±0.000065(±0.001316)s
    poll interval: 16s, missing polls: 0
    root dispersion: 0.001541s, root delay:0.086807s
1.nixos.pool.ntp.org:123/94.237.79.110:123 (4): -0.000349±0.000013(±0.001741)s
    poll interval: 16s, missing polls: 0
    root dispersion: 0.000793s, root delay:0.001633s
2.nixos.pool.ntp.org:123/[2400:6180:0:d0::1157:4003]:123 (2): -0.002708±0.000094(±0.001795)s
    poll interval: 16s, missing polls: 0
    root dispersion: 0.077682s, root delay:0.241318s
3.nixos.pool.ntp.org:123/54.251.47.36:123 (6): +0.002091±0.006765(±0.019909)s
    poll interval: 16s, missing polls: 0
    root dispersion: 0.001083s, root delay:0.000916s

Servers:
```
