From: "hweissi" <hweissi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Thu, 18 Apr 2024 18:48:21 +0000
Message-ID: <304662.c2064923685@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2064923685
X-GitHub-Login: hweissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, with kitty 0.34.4 and hyperland from commit `82222342f10a7eff0ec9be972153e740d0f95213`.

For me, removing `background_blur 1` from my kitty config fixed the issue.
Maybe it's connected to having 2 different blurs (from kitty and hyprland) enabled at the same time.
