From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: new Nvidia beta driver 550.40.07
Date: Wed, 31 Jan 2024 12:14:52 +0000
Message-ID: <285112.c1918991196@nixpkgs.nixlore.dev>
In-Reply-To: <285112@nixpkgs.nixlore.dev>
References: <285112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285112#issuecomment-1918991196
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is expected, since AFAIK unpriviledged applications being able to cause a shutdown at will constitutes a DDOS vulnerability (I think). Use ```sudo reboot```, the graphical shutdown, the physical button or just cut the power. Of course, this is assuming you have nothing running on there that cannot handle a little downtime (like some kind of mission critical server, for instance). If by any chance you do, untangling ```waiting for lock``` could get significantly more troublesome.
