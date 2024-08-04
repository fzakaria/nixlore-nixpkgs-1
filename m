From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Sun, 04 Aug 2024 17:57:46 +0000
Message-ID: <331341.rc1703325452@nixpkgs.nixlore.dev>
In-Reply-To: <331341.rc1699120351@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev> <331341.rc1699120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#discussion_r1703325452
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix

I tried compiling ladybird with that change, and it still worked, I don't know any other package that currently uses our variant of skia and not a vendored one.

But properly going to drop the skia stuff from this pr as it is not strictly necessary for building these fonts and currently doesn't work for skia-python correctly due to some undefined symbols.
