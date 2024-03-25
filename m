From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Mon, 25 Mar 2024 20:38:03 +0000
Message-ID: <278362.c2018872451@nixpkgs.nixlore.dev>
In-Reply-To: <278362@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#issuecomment-2018872451
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try, but it would never show a pinentry for me, even after I added pinentry-gtk2 to the system packages. (Maybe I should have restarted or at least re-logged-in?)

But somehow the journal log says 
```
Mär 25 21:21:11 riviera .goldwarden-wrapped[2553526]: [INF] [21:21] [Goldwarden > Pinentry] >>> Asking for pin |Unlock Goldwarden|Enter the vault PIN|
```
without any indication that it couldn’t fin a pinenry or so?

Maybe the package should have a suitable pinentry as a runtime dependency so that it will work for everyone? Not sure.
