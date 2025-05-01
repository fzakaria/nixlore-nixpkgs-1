From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumphfdl: init at 1.6.1
Date: Thu, 01 May 2025 17:10:48 +0000
Message-ID: <402475.c2845278380@nixpkgs.nixlore.dev>
In-Reply-To: <402475@nixpkgs.nixlore.dev>
References: <402475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402475#issuecomment-2845278380
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The README of the `dumphfdl` says that the program builds on MacOS.
However, I don't have a Mac and do not know how to debug the `darwin` build failures.
Therefore, I've set `platforms = lib.platforms.linux;`
The package works under Linux and it can be a starting point for anybody who wants to package `dumphfdl` for MacOS.
