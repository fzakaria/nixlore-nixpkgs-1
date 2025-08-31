From: "SourLemonJuice" <SourLemonJuice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Sun, 31 Aug 2025 08:00:03 +0000
Message-ID: <292632.c3239887637@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-3239887637
X-GitHub-Login: SourLemonJuice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about to run `kbuildsycoca6` or `kbuildsycoca5` as user? Google's AI and this forum tell me it can force rebuild KDE's menu cache, and it works on my Archlinux.\
[How to reload application menu in Plasma 5](https://forum.kde.org/viewtopic.php%3Ff=289&t=129411.html)

In my case, I need relogin or even reboot to see the new installed app when using nix package manager. Rebuild the cache can fix it.
