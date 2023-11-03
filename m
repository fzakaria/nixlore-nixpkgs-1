From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim-user-space: add bfb-install
Date: Fri, 03 Nov 2023 14:54:28 +0000
Message-ID: <261376.c1792590167@nixpkgs.nixlore.dev>
In-Reply-To: <261376@nixpkgs.nixlore.dev>
References: <261376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261376#issuecomment-1792590167
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. Have you tested bfb-install on a BlueField?

I've tested on a host with bluefield attached. The current version works for me.
```
result/bin/bfb-install --bfb ~/markus-installer.bfb --rshim rshim0
Pushing bfb
 484MiB 0:01:10 [6.90MiB/s] [                     <=>                          ]
Collecting BlueField booting status. Press Ctrl+C to stop…
 INFO[BL2]: start
 INFO[BL2]: DDR POST passed
 INFO[BL2]: UEFI loaded
 INFO[BL31]: start
 INFO[BL31]: lifecycle GA Secured
 INFO[BL31]: runtime
 INFO[UEFI]: eMMC init
 INFO[UEFI]: UPVS valid
 INFO[UEFI]: eMMC probed
 INFO[UEFI]: PMI: updates started
 INFO[UEFI]: PMI: boot image update
 INFO[UEFI]: PMI: updates completed, status 0
 INFO[UEFI]: PCIe enum start
 INFO[UEFI]: PCIe enum end
 INFO[UEFI]: exit Boot Service

^C
```
