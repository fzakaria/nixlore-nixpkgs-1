From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: incoming connection (Windows -> NixOS) doesn't work
Date: Wed, 07 May 2025 21:55:03 +0000
Message-ID: <404645.c2860481242@nixpkgs.nixlore.dev>
In-Reply-To: <404645@nixpkgs.nixlore.dev>
References: <404645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404645#issuecomment-2860481242
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> firewall issue? Open up the port

Probably not, teamviewer should be doing nat-hole-punching. So the firewall couldn't probably care less.

> Also, this is suspicious [...] teamviewerd[...]: sh: Zeile 1: su: Kommando nicht gefunden.
> why is it trying to switch users?

For the non-german speaking among us: this means `sh: Line 1: su: Command not found`
My uneducated guess would be that team-viewer runs as some daemon-user and switches to the correct user on demand or uses root commands`
