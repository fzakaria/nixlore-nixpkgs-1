From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add nixpkgs-help
Date: Tue, 22 Apr 2025 18:04:32 +0000
Message-ID: <400381.c2822088727@nixpkgs.nixlore.dev>
In-Reply-To: <400381@nixpkgs.nixlore.dev>
References: <400381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400381#issuecomment-2822088727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-manual derivation seems to explicitly move from index.html to manual.html...

that seems wrong? (at least without patching references of index.html to manual.html). Not sure why it does that. Is it only really meant to be served with the *name* index.html, remapped in a webserver or something?

https://github.com/NixOS/nixpkgs/blob/29662380daddf1bdf7cc3cf48c4fed04e574602d/doc/doc-support/package.nix#L100
