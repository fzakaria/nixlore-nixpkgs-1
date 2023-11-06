From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rshim-user-space: add bfb-install
Date: Mon, 06 Nov 2023 10:11:05 +0000
Message-ID: <261376.c1794484209@nixpkgs.nixlore.dev>
In-Reply-To: <261376@nixpkgs.nixlore.dev>
References: <261376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261376#issuecomment-1794484209
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i retested with an attached Bluefield after making bfb-install optional:
```
bfb-install  -r rshim1 -b installer.bfb 
Pushing bfb
1.26GiB 0:02:23 [9.00MiB/s] [                                                                                   <=>                                 ]
Collecting BlueField booting status. Press Ctrl+C to stop…
 INFO[BL2]: start
 INFO[BL2]: DDR POST passed
 INFO[BL2]: UEFI loaded
 INFO[BL31]: start
 INFO[BL31]: lifecycle GA Secured
 INFO[BL31]: runtime
 INFO[UEFI]: eMMC init
 INFO[UEFI]: UPVS valid
 WARN[UEFI]: UPVS full
 WARN[UEFI]: UPVS reclaim
 INFO[UEFI]: eMMC probed
 WARN[UEFI]: Var reclaim
 WARN[UEFI]: Var reclaim done
 INFO[UEFI]: PMI: updates started
 INFO[UEFI]: PMI: boot image update
 INFO[UEFI]: PMI: updates completed, status 0
 INFO[UEFI]: PCIe enum start
 INFO[UEFI]: PCIe enum end
 INFO[UEFI]: exit Boot Service
```
