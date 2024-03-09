From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Sat, 09 Mar 2024 20:52:46 +0000
Message-ID: <292980.c1986977172@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-1986977172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing a similar issue which results in crashing on SDDM + Hyprland. Where mine differs is that standard sddm works fine. However, it's themed counterpart does not, instead throwing me into a login loop, after rejecting my password on each attempt. 

At this point, I'm not even sure whether the root cause lies within SDDM, NixOS, Hyprland, or a combination of the three.

#283135
