From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Fri, 31 May 2024 10:07:35 +0000
Message-ID: <315127.c2141692992@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2141692992
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*sigh* To be frank, I've just dropped the whole home-manager act on this system because it's being way more of a PITA than I'm willing to realistically deal with on a daily driver. In addition to the whole missing drivers/libraries problem, it's been causing system apps and services to segfault left, right, and center, it even breaks Brave's download dialog, even on a non-HM-managed Flatpak install...
I can't seem to fix any of these major issues except by completely uninstalling home-manager.
I will be closing this issue for the time being, as it is no longer relevant at the moment since I ditched HM and have migrated everything back to APT, .deb's, and Flatpaks, as it was before my first struggles with NixOS.
I'm sure HM is a very, **very** useful bit of software for a ton of people, but for my hyper-specific use case, on my particular hardware, on this particular Linux distro--let's be honest--it's just been more trouble than it's worth.
