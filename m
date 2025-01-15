From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ruffle-bin: init at 2025-01-13 (#285887)
Date: Wed, 15 Jan 2025 18:22:15 +0000
Message-ID: <373520.c2593652124@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520#issuecomment-2593652124
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that ruffle's default behavior regarding the openh264 library is to download it if it doesn't find it at runtime. It specifically needs the previous release 2.4.1 of the library. This should probably be ported over to the compiled ruffle package as well. 

> It seems like the resolution in earlier issues was just that it’d take a simple build system tweak to build the part of Ruffle people actually use, or a simple patch to the build system to be able to build everything without pulling in the determinism feature in the player. I think that would be preferable to maintaining a parallel binary package.

This is right which is why I'm likely going to keep this pr as a draft for the time being till we can write up a solution for ruffle itself.
