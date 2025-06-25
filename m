From: "erkingoksuu" <erkingoksuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.3.0-qt6 -> 1.4.0-qt6
Date: Wed, 25 Jun 2025 05:55:25 +0000
Message-ID: <419783.c3003431762@nixpkgs.nixlore.dev>
In-Reply-To: <419783@nixpkgs.nixlore.dev>
References: <419783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419783#issuecomment-3003431762
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked both,

1. > nix path-info --recursive ./result | grep sdl3
/nix/store/3yg80girqw2kplxf9ykkf0gz0c4ivqv7-sdl3-3.2.16-lib

2. As said in maintainers page, I tested with MC 1.21.90 in version 1.3.0-qt6 the client give an error, but as expected in new version 1.4.0-qt6 Its open without error.
