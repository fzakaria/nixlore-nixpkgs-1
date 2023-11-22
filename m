From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 22 Nov 2023 23:05:41 +0000
Message-ID: <268618.c1823610293@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1823610293
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried applying just the patch from here, and while it builds, I can't get the camera to output any signal.
> 
> I didn't try cherry-picking in [master...andresilva:nixpkgs:ipu6-updates](https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates) in addition to the changes from here.

That's what I found as well. I had working video prior but also had an out of nixpkgs patch of `ivsc-firmware` which may have broke.

I have also updated the remaining Intel packages in my WIP branch (https://github.com/Princemachiavelli/nixpkgs/tree/linux_6_6_ipu6_wip) but I still get no video.
