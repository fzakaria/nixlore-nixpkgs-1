From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Mon, 23 Jun 2025 05:32:25 +0000
Message-ID: <409850.c2994983059@nixpkgs.nixlore.dev>
In-Reply-To: <409850@nixpkgs.nixlore.dev>
References: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850#issuecomment-2994983059
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive got same problem with many of KDE apps:
```
michal@dinth-nixos-desktop:/etc/ > okular
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
michal@dinth-nixos-desktop:/etc/ > konsole
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0
```
