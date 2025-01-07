From: "glenernstrom" <glenernstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fiji/ImageJ crashing with File > Open
Date: Tue, 07 Jan 2025 16:48:54 +0000
Message-ID: <370030.c2575777492@nixpkgs.nixlore.dev>
In-Reply-To: <370030@nixpkgs.nixlore.dev>
References: <370030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370030#issuecomment-2575777492
X-GitHub-Login: glenernstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, no. I added pkgs.glib to my configuration.nix followed by a rebuild. Issue persists: crashes when using File > Open. Let me know how I can help in other ways if that would be useful. I'm not a trained programmer, but I am a scientist that uses this app a lot. Happy to help in any way. I happen to be on KDE Plasma and now running nixos-unstable. Same issue either way on 24.11 or unstable.

- The app will run fine* if I run steam-run ./Fiji.app/ImageJ-linux64 from the downloaded binary from the Fiji download page here: https://imagej.net/software/fiji/downloads, I downloaded Linux64 (with JRE).

*the plugins can be updated with steam-run -- would be great if that can be worked in somehow in a similar way other apps with built-in installers are packaged

Sent with [Proton Mail](https://proton.me/mail/home) secure email.

On Wednesday, January 1st, 2025 at 7:10 PM, aucub ***@***.***> wrote:

> Will it work properly if glib is installed?
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/370030#issuecomment-2567193433), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/A5MKNMZQNLR4MIYRZ5QD4DT2IR7XVAVCNFSM6AAAAABUO6PPAKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDKNRXGE4TGNBTGM).
> You are receiving this because you authored the thread.Message ID: ***@***.***>
