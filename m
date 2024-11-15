From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine-discord-ipc-bridge: unstable-2023-08-09 -> 0.0.3
Date: Fri, 15 Nov 2024 20:50:34 +0000
Message-ID: <353900.c2479903815@nixpkgs.nixlore.dev>
In-Reply-To: <353900@nixpkgs.nixlore.dev>
References: <353900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353900#issuecomment-2479903815
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this suppose to build on x86_64 Linux platforms? When I try to install it onto my NixOS install (AMD CPU desktop), I get this error

You are supposed to build this using mingw, as it will be running in Wine. You can do so by building `pkgsCross.mingw32.wine-discord-ipc-bridge`
