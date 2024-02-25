From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Sun, 25 Feb 2024 12:19:44 +0000
Message-ID: <287805.c1962918553@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#issuecomment-1962918553
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bumping, just built it and verified with this that I'm running the new release

```
swaymsg -t get_version
sway version 1.9
```

for my configuration everything appears to be working as expected, screen lock works, xdg-desktop-portal-wlr/screen sharing works as well.
