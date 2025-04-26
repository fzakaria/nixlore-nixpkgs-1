From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Sat, 26 Apr 2025 13:44:45 +0000
Message-ID: <372034.c2832210097@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2832210097
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But it should not be necessary for Niri to disable the wlr portal outright
> 
> Correct. It doesn't outright disable it though; it simply _doesn't enable it_.

My bad, I should've looked at the actual change(s), not just the discussion.

(Just doublechecked: Niri's niri-portals.conf gets installed and picked up as /run/current-system/sw/share/xdg-desktop-portal/niri-portals.conf, so no need for the module to do the stuff I mentioned in the previous comment. Enabling Niri and Sway on the same system works correctly.)
