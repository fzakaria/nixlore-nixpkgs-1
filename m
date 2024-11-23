From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Sat, 23 Nov 2024 03:28:13 +0000
Message-ID: <357949.c2495271387@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2495271387
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it seems to be a musl only thing and nix has completely replaced autoconf with meson(not in nixpkgs yet) I won't look further in to it.

If someone wants to look in to it then probably start at 
https://github.com/NixOS/nix/blob/278e02c0efc83bdaec0c93bb8315560528516ab0/mk/lib.mk#L85
https://github.com/NixOS/nix/blob/278e02c0efc83bdaec0c93bb8315560528516ab0/mk/programs.mk#L34
