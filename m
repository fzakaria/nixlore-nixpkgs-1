From: "urocylus" <urocylus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes to tty after quick login
Date: Sat, 01 Jun 2024 01:26:49 +0000
Message-ID: <292980.c2143198619@nixpkgs.nixlore.dev>
In-Reply-To: <292980@nixpkgs.nixlore.dev>
References: <292980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292980#issuecomment-2143198619
X-GitHub-Login: urocylus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm facing a similar issue which results in crashing on SDDM + Hyprland. Where mine differs is that standard sddm works fine. However, it's themed counterpart does not, instead throwing me into a login loop, after rejecting my password on each attempt.
> 
> At this point, I'm not even sure whether the root cause lies within SDDM, NixOS, Hyprland, or a combination of the three.
> 
> #283135

Having the same issue with SDDM, Hyprland, and NixOS, except the issue occurs whether SDDM is themed or not, and it never rejects my password.
