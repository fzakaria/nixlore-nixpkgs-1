From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Wed, 13 Aug 2025 00:19:26 +0000
Message-ID: <322957.c3181692164@nixpkgs.nixlore.dev>
In-Reply-To: <322957@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#issuecomment-3181692164
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time I had look at it, 24.11 broke the build due to some clash with the forked `skia` and `gn`. I had also tried to incorporate some of the feedback here that seemed incompatible with the build process of this particular package. Obviously since then nixpkgs 25.05 and friction-graphics 1.0.0-RC2 have been released, so perhaps these issues have solved themselves. I'll give it another crack soon.

(Worth noting perhaps that I had a working version of v0.9.6 in a flake at https://github.com/socksy/friction-graphics-flake)
