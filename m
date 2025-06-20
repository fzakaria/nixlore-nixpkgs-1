From: "b0lle" <b0lle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvdauthor: fix cross build
Date: Fri, 20 Jun 2025 18:41:10 +0000
Message-ID: <373460.c2992508857@nixpkgs.nixlore.dev>
In-Reply-To: <373460@nixpkgs.nixlore.dev>
References: <373460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373460#issuecomment-2992508857
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now unable to install dvdauthor directly.
Got the following error:
```
dauthor-0.7.2.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/y0mwysn7mzcg4nrrsajxlr1byw8b09ws-dvdauthor-0.7.2.ta>
source root is dvdauthor
setting SOURCE_DATE_EPOCH to timestamp 1483140372 of file "dvdauthor/doc/video_format.7"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
You must have libxml2 (>= 2.6.0) installed

```
