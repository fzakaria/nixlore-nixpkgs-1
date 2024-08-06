From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dictionary warnings during GNOME Evolution startup
Date: Tue, 06 Aug 2024 17:46:41 +0000
Message-ID: <332736.c2271823146@nixpkgs.nixlore.dev>
In-Reply-To: <332736@nixpkgs.nixlore.dev>
References: <332736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332736#issuecomment-2271823146
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you install the spell checker dictionaries?

I'm installing [aspell dictionaries as user packages](https://gitlab.com/engmark/root/-/blob/745d876092644dbd755b64bdaefdb0593a31ca0e/modules/gui.nix#L806-813) and [hunspell dictionaries as system packages](https://gitlab.com/engmark/root/-/blob/745d876092644dbd755b64bdaefdb0593a31ca0e/modules/gui.nix#L40-46) (in a seemingly failed attempt at getting LibreOffice to notice them).

> Evolution uses gspell, which uses Enchant, so you will need to install one of the dictionaries for it.

*Another* spell checking framework?

> At least hunspell dictionaries like `hunspellDicts.de_DE` should just work in `environment.systemPackages` since hunspell data directory is in `environment.pathsToLink`:
> 
> https://github.com/NixOS/nixpkgs/blob/4c33e4b301d5a6e8d2ce95e5047b6d92f793971d/nixos/modules/config/system-path.nix#L155

I mean, there's a list of "Unknown (de)", "Unknown (de_DE)", etc. dictionaries shown in Evolution, but it still fails just as much.
