From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Thu, 02 May 2024 08:22:26 +0000
Message-ID: <308324.c2089881926@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2089881926
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add that there are other desktop file keys that have the ability to hold an absolute path, both standardised (`Icon`) and custom (`X-Lomiri-Splash-Image`).

I think that could lead to icons of copied desktop files going missing, if the store path they originally referenced gets GC'd. More of a cosmetic issue though.

One instance I'm aware of where an absolute icon path is required, for bug workaround reasons I haven't fully understood yet:

https://github.com/NixOS/nixpkgs/blob/bafcff9b1556f7e06399104d99768aa0f80030e5/pkgs/desktops/lomiri/applications/morph-browser/default.nix#L59-L65
