From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: stdenv.is -> stdenv.hostPlatform.is
Date: Sat, 16 Nov 2024 05:27:05 +0000
Message-ID: <356363.c2480413627@nixpkgs.nixlore.dev>
In-Reply-To: <356363@nixpkgs.nixlore.dev>
References: <356363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356363#issuecomment-2480413627
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unsure about the second commit here. Is it going to work with cross? Don’t we want a `canExecute` thing instead?

https://github.com/NixOS/nixpkgs/blob/cac8a72e28e533916f63e529133f6efd3ed6a4d6/pkgs/stdenv/generic/make-derivation.nix#L249 canExecute is added by stdenv on top

However not sure if it's added when doing overrideAttrs  like done in lua-modules
