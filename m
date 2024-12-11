From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Wed, 11 Dec 2024 09:40:53 +0000
Message-ID: <282798.c2535324944@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2535324944
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fenix uses `name` for buildVscodeExtension.
https://github.com/nix-community/fenix/blob/main/default.nix#L191

nixpkgs uses `pname` for buildVscodeExtension.
https://github.com/NixOS/nixpkgs/blob/staging/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix#L75

I think fenix should be fixed.
