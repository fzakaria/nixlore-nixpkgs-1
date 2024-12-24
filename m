From: "spitulax" <spitulax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odinlang project fails to build, reason: ld cannot find <static libraries> no such file or directory.
Date: Tue, 24 Dec 2024 06:23:54 +0000
Message-ID: <338972.c2560716222@nixpkgs.nixlore.dev>
In-Reply-To: <338972@nixpkgs.nixlore.dev>
References: <338972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338972#issuecomment-2560716222
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with the Odin compiler. It cannot link to libraries shipped into the compiler, you have to compile the libraries with Nix, or fetch it from `nixpkgs`. But currently in `nixos-unstable`, `raylib` is still in version `5.0` but the Odin binding from the latest compiler is in version `5.5`.
