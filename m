From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-desktop/gdm?: Screen Lock requires GDM
Date: Wed, 11 Jun 2025 13:46:43 +0000
Message-ID: <415677.c2962822120@nixpkgs.nixlore.dev>
In-Reply-To: <415677@nixpkgs.nixlore.dev>
References: <415677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415677#issuecomment-2962822120
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.displayManager.gdm.enable = true;`

Okay, I'm tracking now.  I looked at my history and I somehow overwrote that very important line of code.  It works perfectly again after rebuilding with it.  Thank you for pointing out my error @emaryn.  Marking closed.

Other users, don't do what I did! :)
