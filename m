From: "stusmall" <stusmall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-profiles-daemon: Add assertion with auto-cpufreq
Date: Sat, 08 Jun 2024 19:09:57 +0000
Message-ID: <318342.c2156144537@nixpkgs.nixlore.dev>
In-Reply-To: <318342@nixpkgs.nixlore.dev>
References: <318342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318342#issuecomment-2156144537
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is baby's first NixOS commit. I tried reading through documentation to make sure I'm following convention, but a few things were unclear.  If I've done something wrong, please don't be afraid to tell me to RTFM and send me in the general direction of docs.

The one thing that was least clear to me was how to test this change.  Most of what I saw in documentation revolved around build/testing packages and not configuration changes.

This assertion triggers on a pretty easy situation to get into, [having gnome and auto-cpufreq both enabled](https://github.com/NixOS/nixpkgs/issues/126320#issuecomment-2156124649).  [While there is no situation where a user would want that](https://github.com/AdnanHodzic/auto-cpufreq/issues/277), I think this will probably still be considered a breaking change and should target a future release.  I made my PR target master for this reason, but let me know if that's wrong.
