From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: 6.32.06 -> 6.32.08, fix on darwin, move to pkgs/by-name
Date: Fri, 15 Nov 2024 19:12:14 +0000
Message-ID: <355981.rc1844341824@nixpkgs.nixlore.dev>
In-Reply-To: <355981.rc1844034239@nixpkgs.nixlore.dev>
References: <355981@nixpkgs.nixlore.dev> <355981.rc1844034239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355981#discussion_r1844341824
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root5/package.nix b/pkgs/by-name/ro/root5/package.nix
> @@ -1,27 +1,26 @@
> [...]
> -, zlib
> -, libxml2
> -, libxcrypt
> -, lz4
> -, xz
> -, gsl
> -, xxHash
> -, Cocoa

This is how new SDK works in nixpkgs [1], everything is put together in a similar way to it's done by Apple. The individual packages are now empty dummies and OpenGL in the cmake flag even breaks the build. I was in shock too :)

[1] https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295
