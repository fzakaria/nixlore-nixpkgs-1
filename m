From: "MichaelMcDonnell" <MichaelMcDonnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer/cd-dvd: UEFI boot doesn't work
Date: Thu, 27 Mar 2025 21:36:24 +0000
Message-ID: <393759.c2759528218@nixpkgs.nixlore.dev>
In-Reply-To: <393759@nixpkgs.nixlore.dev>
References: <393759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393759#issuecomment-2759528218
X-GitHub-Login: MichaelMcDonnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from the RPM version of GNOME Boxes to the Flatpak and now it works! It looks like [the UEFI support in GNOME Boxes is broken unless you use Flatpak](https://discourse.gnome.org/t/using-boxes-to-run-gnome-os/19522/6).

Sorry for the confusion! And thank you for your help @ElvishJerricco.

Now, I'll try to figure out why my Framework 13 AMD is still not booting the ISO images.
