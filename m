From: "JonathanTroyer" <JonathanTroyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: hash mismatch in fixed-output derivation for spotify-1.2.64.408 aarch64
Date: Mon, 15 Sep 2025 03:15:44 +0000
Message-ID: <411745.c3290327905@nixpkgs.nixlore.dev>
In-Reply-To: <411745@nixpkgs.nixlore.dev>
References: <411745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411745#issuecomment-3290327905
X-GitHub-Login: JonathanTroyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this again today:
error: hash mismatch in fixed-output derivation '/nix/store/gw8sd4bwvyqxka9jzfpd4w13gy2b7zlc-SpotifyARM64.dmg.drv':
         specified: sha256-bs+rSMfIFG0FyHGDUtuk6tSbd5l6r6qUNH20hQQjZC0=
            got:    sha256-fTyACxbyIgg7EwIgnNvNerJGUwAVLP2bg0TMnOegWeQ=

Current package version: spotify-1.2.70.409 (vs 1.2.64.408 in original issue) Download URL: https://web.archive.org/web/20250826093914/https://download.scdn.co/SpotifyARM64.dmg

System:
• aarch64-darwin
• nixpkgs unstable (25.11.830b3f0)

Is there any way to fix this more generally, or just wait for the archive url to update correctly?
