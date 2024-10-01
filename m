From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Tue, 01 Oct 2024 10:51:04 +0000
Message-ID: <340215.c2385456682@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2385456682
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prolly needs smth like this:

https://github.com/NixOS/nixpkgs/blob/d78d09350ac7dfe503cf48cbc59764aef4157b9a/pkgs/development/libraries/SDL2/default.nix#L206-L218

...but for `$out/bin` & just whatever X11/wayland libs it wants to `dlopen()`.
