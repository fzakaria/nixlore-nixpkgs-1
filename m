From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Mon, 27 Jan 2025 12:18:13 +0000
Message-ID: <294622.c2615607596@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#issuecomment-2615607596
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Should i make a pull request on xephen with the patch or it's only useful for nix?

It is useful for others too, since it makes building with clang easier as well.

To test the cross build you could build `pkgsCross.aarch64-multiplatform.xephem`, but this will download and build a lot of dependencies too. In any case, I still need to figure out how to cross-compile motif (dependency of xephem) in #375381.
