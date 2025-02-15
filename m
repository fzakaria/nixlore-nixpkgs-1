From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: install missing icons
Date: Sat, 15 Feb 2025 16:41:04 +0000
Message-ID: <381004.c2660997311@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004#issuecomment-2660997311
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a different machine now, where I've never used simple-scan before and now if I checked out latest nixpkgs, if I build simple-scanner:
![2025-02-15_17-13-27_screenshot](https://github.com/user-attachments/assets/74b893e4-a532-481c-aa4c-91a61d61e124)

and then if I uncomment my changes:
![2025-02-15_17-16-24_screenshot](https://github.com/user-attachments/assets/adc0e76e-3b47-44db-9f7d-3833245640fb)

Though, now come to think of it, if I'd still have simple-scan in my user packages on my other machine, the app would use the icons I just linked to the share directory of course (don't have access to that machine for the weekend)... I may have been stupid on that one

Right, the initial icons you mentioned also weren't included to be fixed at all, those were probably always there for me too, but only these here ofc: https://github.com/GNOME/simple-scan/tree/master/data/icons/scalable/actions

however, if I understand the GResource process correct now, this still shouldn't be needed, but these icons would be in the binary and be referenced from there and no racing of any sort could occur
I'd say this fix is okay for now, but the issue should maybe opened again to properly look into this
