From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corectrl can't find necesarry programs, I think it might be a spelling error in it's package script
Date: Sat, 24 May 2025 17:19:54 +0000
Message-ID: <410256.c2906938609@nixpkgs.nixlore.dev>
In-Reply-To: <410256@nixpkgs.nixlore.dev>
References: <410256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410256#issuecomment-2906938609
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KneeCapStealer If you want to get into contributing to Nixpkgs, I'd suggest you open a PR. Note that CoreCtrl might be a little difficult to test using `nix run` (and equivalent calls), as it requires a root-owned dbus service to function.

I was able to run CoreCtrl by rebuilding my NixOS config with a local Nixpkgs clone with the type fixed.
