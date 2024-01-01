From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 01 Jan 2024 00:59:30 +0000
Message-ID: <277661.c1873079367@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1873079367
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry - the holidays have been busy, so I'm replying from my phone, but I did get a quick chance to look at this again:

The emulated Edge appeared as `hidraw9` in `dmesg`.  `chmod`ding it did indeed fix the issue temporarily, but I'm not sure how to fix it permanently.  I tried copying over the `modules-load.d` rule as well, but that didn't help.

The `systemd` rule appears to be working, since `hhd` runs when I toggle the setting. I'll double check the `udev` rules next time I'm on the Go. It's building fine, so I expect it's doing what it's supposed to. 

Maybe I need to recruit someone who knows Nix better than I do to take a look.
