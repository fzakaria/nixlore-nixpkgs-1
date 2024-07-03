From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Wed, 03 Jul 2024 10:40:38 +0000
Message-ID: <297434.c2205761061@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2205761061
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New push is tested with nixos test modules.

> As of now the build is failing with the latest zig version

The release version and previous commits cannot work on zig 0.13 which is the default version in nixpkgs master.

> before that when it used to compile it didn't show me ly but just the tty login shell.

It seems that your display-manager doesn't start. Could you check your service log?
