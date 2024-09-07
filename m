From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Sat, 07 Sep 2024 11:41:30 +0000
Message-ID: <339787.c2335161001@nixpkgs.nixlore.dev>
In-Reply-To: <339787@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#issuecomment-2335161001
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I haven't seen the i2c-designware modules before, so I will likely test this myself with them tomorrow.
> 
> unl0kr does load with this PR on my 2 in 1 laptop, however, I do not have any touchscreen support unless I additionally include `intel_lpss_pci` in `boot.initrd.availableKernelModules`.
> 
> I can add it to my specific configuration (since it is specific to my hardware), but I still have some doubts about including kernel modules in the initrd only for certain hardware here. I suppose it would be better to add them to get as much compatibility as we feasibly can, though.

That is my intention. After all, this module is supposed to have unl0kr painlessly work on as much hardware as possible.

I am also looking to see if I could get wacom tablets to work in a reasonable timeframe
