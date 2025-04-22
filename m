From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Tue, 22 Apr 2025 10:40:01 +0000
Message-ID: <372034.c2820911248@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2820911248
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason for niri to disable `xdg.portal.wlr.enable`

Yes, there is a reason: it does absolutely nothing helpful other than provide an inferior screen cast implementation: niri integrates with xdp-gnome, not xdp-wlr.
