From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Tue, 25 Feb 2025 16:14:17 +0000
Message-ID: <374882.c2682536589@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2682536589
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with `pkgs.firefox-bin` 

Also it no longer works with `pkgs.firefox-bin-unwrapped`:
```
       error: function 'anonymous lambda' called with unexpected argument 'cfg'
       at /nix/store/vakyvghg764j21nfxrcscbhqp878qw0m-source/pkgs/applications/networking/browsers/firefox-bin/default.nix:1:1:
            1| { lib, stdenv, fetchurl, config, wrapGAppsHook3, autoPatchelfHook
             | ^
            2| , alsa-lib
```
(https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/firefox.nix#L319)
