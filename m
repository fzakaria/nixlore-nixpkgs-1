From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 08 Nov 2024 14:03:17 +0000
Message-ID: <306767.c2464844583@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2464844583
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, Atemu, Emily, myself and a few others had a discussion in the Nixpkgs contributions chat a couple of days ago about this.
https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$jf0jebi8EnMowgSXY4xnZGM98B07n--yYUGIOioS34Y

I maintain my approval, as this does not redistribute the ROMs, and similar games are already packaged on Nixpkgs. I do not believe such a package will bring harm to the repository, as Nintendo has no legal precedent of abusing the DMCA to take down a package repository that distributes nothing but links to upstream sources and generic patches. In reply to the proposal of deleting this and the rest of the decompiled abandonware, I said the following:

> At this point we might as well nuke every other emulation software in Nixpkgs, as well as QEMU (because it enables people to break Apple's Mac EULA), Tor (because naturally everyone using the spooky dark web is a criminal) and probably every package that might happen to have a legal history. We aren't enabling anyone; Nixpkgs is not the one single source of software - it's not even a source of software, but a source of build scripts. If anything, distributing proprietary code in Hydra would be an issue, but it is not in this situation.
>
> Distributing:
> - A list of dependencies
> - An abstracted link to questionable code
> - A high-level description of the questionable code
> - Generic patching needed for any other Nix package
>
> is probably not a crime.

The port still requires one to own a valid cartridge. We shouldn't assume that the cartridge won't be obtained legally.

Not that any of this matters, of course; we aren't redistributing anything, so I fail to see what kind of legal standing any game company would have against us here.
