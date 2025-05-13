From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netgen: add support for Darwin platform
Date: Tue, 13 May 2025 23:14:41 +0000
Message-ID: <404813.c2878159834@nixpkgs.nixlore.dev>
In-Reply-To: <404813@nixpkgs.nixlore.dev>
References: <404813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404813#issuecomment-2878159834
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds & runs, macos 12 x86_64.

I thought this patch is still not perfect
The netgen program will raise an segfault error on exit on macos.

BTW, can you see the netgen icon when symlink $out/Applications/netgen.app to ~/Applications/netgen.app ? I am building the recipe remotely using a mac mini server and cannot test it.
