From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper is not in the user's timezone
Date: Tue, 07 May 2024 01:17:08 +0000
Message-ID: <309683.c2097186749@nixpkgs.nixlore.dev>
In-Reply-To: <309683@nixpkgs.nixlore.dev>
References: <309683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309683#issuecomment-2097186749
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I'm using home-manager so I'm not sure how to set that.
2. All of the bridges I'm using are reporting the wrong time. And I don't believe this is bridge related because using CTRL+SHIFT+I to access the browser console and ask it for the timezone, gives UTC.

Running `TZ=America/New_York beeper` seems to fix the issue. [(Based on this.)](https://discourse.nixos.org/t/home-manager-not-respecting-system-tz/12135)
Apologizes in advance if this is just a home-manager issue, I'm new to using nix.
