From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Thu, 05 Jun 2025 11:06:23 +0000
Message-ID: <413822.c2943749513@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2943749513
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the filesystem you are using.
Can you have a try to build otb locally via `nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild`

This bug is related to File listing order differences across filesystems, see https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2929617492
