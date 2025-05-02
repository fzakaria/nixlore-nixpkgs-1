From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumphfdl: init at 1.6.1
Date: Fri, 02 May 2025 03:22:39 +0000
Message-ID: <402475.c2846228347@nixpkgs.nixlore.dev>
In-Reply-To: <402475@nixpkgs.nixlore.dev>
References: <402475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402475#issuecomment-2846228347
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The README of the `dumphfdl` says that the program builds on MacOS. However, I don't have a Mac and do not know how to debug the `darwin` build failures. Therefore, I've set `platforms = lib.platforms.linux;` The package works under Linux and it can be a starting point for anybody who wants to package `dumphfdl` for MacOS.

If it's supported upstream but not in nixpkgs then platforms should be `linux ++ darwin` and set bad platforms to darwin.
