From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Fri, 19 Jul 2024 00:17:56 +0000
Message-ID: <328009.c2237802916@nixpkgs.nixlore.dev>
In-Reply-To: <328009@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#issuecomment-2237802916
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Style changes, also, the `allegro` egg got an update since Nagy last put up the packages. Allegro now depends on the `chicken` egg, which doesn't exist, so I explicitly wrote out its egg deps in the overrides. I think that's what's confusing ofBorg as well. Lastly, there were a bunch of added features to `allegro` that I didn't look through, but it needs `libX11` and `libGLU` to compile.

Because I still can't figure out `nixpkgs-review`, I'm using my own script to test builds. All packages not marked broken built successfully on x86_64-linux
