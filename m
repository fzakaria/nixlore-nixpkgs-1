From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigpy-cli: init at 1.0.4
Date: Tue, 20 Feb 2024 14:56:48 +0000
Message-ID: <289805.r1890653042@nixpkgs.nixlore.dev>
In-Reply-To: <289805@nixpkgs.nixlore.dev>
References: <289805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289805#pullrequestreview-1890653042
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/289805#issuecomment-1954380964)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-289805]$ sudo ./results/zigpy-cli/bin/zigpy radio znp /dev/ttyACM0 energy-scan
[...]
Channel energy (mean of 1 / 5):
------------------------------------------------
 ! Different radios compute channel energy differently

 + Lower energy is better
 + Active Zigbee networks on a channel may still cause congestion
 + TX on 26 in North America may be with lower power due to regulations
 + Zigbee channels 15, 20, 25 fall between WiFi channels 1, 6, 11
 + Some Zigbee devices only join networks on channels 15, 20, and 25
 + Current channel is enclosed in [square brackets]
------------------------------------------------
 - [11 ]    41.96%  #########################################
 -  12      55.29%  #######################################################
 -  13      28.63%  ############################
 -  14      10.20%  ##########
 -  15       9.02%  #########
[...]
```

Beside the nitpicking, looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
