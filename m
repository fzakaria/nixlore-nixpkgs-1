From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cjs: 5.8.0 -> 6.0.0
Date: Sat, 18 Nov 2023 02:45:42 +0000
Message-ID: <268211.c1817337492@nixpkgs.nixlore.dev>
In-Reply-To: <268211@nixpkgs.nixlore.dev>
References: <268211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268211#issuecomment-1817337492
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer having the version number aligned with other parts of Cinnamon, at least before 23.11 is branched-off. This PR does not bring stuff other than build fixes, so for end users nothing is hold back.

I will start looking into Cinnamon 6 once GNOME 45 is done (the merge should happen soon), I actually already tried `@mtwebster`'s various `condor` branches and the wayland session starts, hopefully there are no too much painful things for us.
