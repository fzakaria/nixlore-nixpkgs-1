From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Sun, 25 Aug 2024 08:52:44 +0000
Message-ID: <327982.c2308739361@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2308739361
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my try at the binary package: https://github.com/MordragT/nixos/blob/master/pkgs/by-name/zen-browser-bin/default.nix
Dont know if this is common knowledge but the MOZ_LEGACY_PROFILES=1 environmental variable must be set so that you can declaratively change settings and install extensions like here: https://github.com/MordragT/nixos/blob/master/home/modules/programs/zen-browser.nix

Edit: Just for clarification, the firefoxAddons namespace is my [own namespace](https://github.com/MordragT/nixos/tree/master/pkgs/by-scope/firefox-addons) so you will have to provide your own extensions and cannot just copy the homeManager module.
