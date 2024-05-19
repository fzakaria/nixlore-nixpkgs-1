From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zelda64Recomp
Date: Sun, 19 May 2024 11:59:23 +0000
Message-ID: <310947.c2119210112@nixpkgs.nixlore.dev>
In-Reply-To: <310947@nixpkgs.nixlore.dev>
References: <310947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310947#issuecomment-2119210112
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to patchelf it to use the nixos interpreter. 

I've managed to build everything but it segfaults at launch. mmdecomp + new python packages, n64recomp and zelda64recomp. I've had to wrestle with building the recomp using clang's stdenv since upstream uses that so it's probably something with that.
