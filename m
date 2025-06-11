From: "amethys7dev" <amethys7dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Wed, 11 Jun 2025 19:12:44 +0000
Message-ID: <415892.c2963891221@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2963891221
X-GitHub-Login: amethys7dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related? [NixOS/nix#12413 (comment)](https://github.com/NixOS/nix/issues/12413#issuecomment-2888450052)

Yeah definitely is related. That being said, I disagree with the conclusion that there is no way to escape spaces in -rpath as I'm able to define the argument in a bash array and have it working with a space in the directory name. Should I close it as a duplicate?
