From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fteqw: desktop file, tools, fteqtv, master server, & plugins missing
Date: Thu, 25 Jul 2024 08:17:40 +0000
Message-ID: <329805.c2249738494@nixpkgs.nixlore.dev>
In-Reply-To: <329805@nixpkgs.nixlore.dev>
References: <329805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329805#issuecomment-2249738494
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the question here then is if we should just ship one `fteqw` derivation that contains _all_ of those, or if it should continue to be split up like it is now, where each derivation is a different build. I could be convinced either way easily, but it does seem like a bit much to install the entire `fteqw` derivation containing both client and server and fteqtv and such, if all you need is the iqmtool.

Anyway, I don't know which is the right way forward here, but I've toyed with getting it working and it doesn't seem to be too much work, so I'm open to suggestions on this one @0n-s .
