From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open link in plex-desktop
Date: Sat, 26 Oct 2024 01:23:03 +0000
Message-ID: <349158.c2439158882@nixpkgs.nixlore.dev>
In-Reply-To: <349158@nixpkgs.nixlore.dev>
References: <349158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349158#issuecomment-2439158882
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, nothing looks obviously off to me. Testing without the snippet I mentioned earlier does give me the same error but that goes away as soon as I add it back and restart. Only main difference I see is I'm not including `xdg-portals-hyprland` in the list of extraPortals. One other thing you could try is seeing if updating your lock file has any effect?
