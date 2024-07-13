From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsCross.mingwW64.libimobiledevice: fix build
Date: Sat, 13 Jul 2024 18:51:47 +0000
Message-ID: <326880.c2227045465@nixpkgs.nixlore.dev>
In-Reply-To: <326880@nixpkgs.nixlore.dev>
References: <326880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326880#issuecomment-2227045465
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, what I meant is, even after adding `lib.platforms.windows` or even `[ "x86_64-w64-mingw32" ]` to the list of supported platforms (to say, `libimobiledevice-glue`), it still fails `pkgsCross.mingwW64.libimobiledevice-glue` due to attempting to build on an unsupported platform. so I probably have to dig through `lib.systems.*` and figure out what mess is there
