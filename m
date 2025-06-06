From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Fri, 06 Jun 2025 07:27:01 +0000
Message-ID: <413822.c2948351434@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2948351434
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daspk04 i catch the generated test cxx file via nix develop on btrfs filesystem, maybe you can reproduce this build failure on btrfs volume via nix develop.
Also, nix build its drv on /tmp, it depends if you mount tmpfs on /tmp.
I guess @imincik mount tmpfs on /tmp.
