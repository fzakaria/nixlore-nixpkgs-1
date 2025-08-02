From: "Jack-Works" <Jack-Works@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Sat, 02 Aug 2025 17:23:14 +0000
Message-ID: <313208.c3146628766@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-3146628766
X-GitHub-Login: Jack-Works
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm trying to open a Java Web Start file [...]
> 
> Have you tried `adoptopenjdk-icedtea-web`? It appears to let you do this. I think you'll need to also pull in `openjfx` if your JWS file uses that.

No, because it does not provide a darwin build. (I'm using nix-darwin). I finally use https://openwebstart.com/
