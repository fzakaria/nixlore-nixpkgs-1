From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: use wrapGAppsHook to fix swaybar svg icons
Date: Sat, 02 Dec 2023 14:28:32 +0000
Message-ID: <271554.c1837161262@nixpkgs.nixlore.dev>
In-Reply-To: <271554@nixpkgs.nixlore.dev>
References: <271554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271554#issuecomment-1837161262
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be a home-manager issue, somehow adding wrapGAppsHook broke i3status's format detection. Which is *weird*. 

The format detection is in https://github.com/i3/i3status/blob/6dac8670fa67d95787f1b35fdcc92ccbcb580ac7/src/auto_detect_format.c#L73 , but I don't see anything unusual in the process tree or anything that would have broken this, so I'm a bit lost here. The process is still called swaybar, at least, so it *should* be getting picked up?
