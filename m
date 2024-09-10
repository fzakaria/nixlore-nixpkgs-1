From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchres: init at 2.2.1
Date: Tue, 10 Sep 2024 16:18:54 +0000
Message-ID: <340709.c2341407494@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709#issuecomment-2341407494
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found mentions of the following packages:
- libx11-dev
- libxrandr-dev

Potentially those missing are causing the X11 issue.

Sources (both from the same individual on different platforms):
- https://forums.libretro.com/t/mme4crt-sr2-switchres-huge-update-most-user-issues-resolved/33352/63
- https://github.com/flathub/org.libretro.RetroArch/issues/183#issuecomment-915840227

More context as to why it might be required to have the development packages included:
- https://github.com/libretro/RetroArch/issues/12244#issuecomment-991884957
