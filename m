From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle vscode` fails to open
Date: Mon, 19 Feb 2024 12:34:47 +0000
Message-ID: <275159.c1952359649@nixpkgs.nixlore.dev>
In-Reply-To: <275159@nixpkgs.nixlore.dev>
References: <275159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275159#issuecomment-1952359649
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a quick look i see these installed files in the package output:
- Isabelle2023/contrib/vscodium-1.70.1/patches
- Isabelle2023/contrib/vscode_extension-20230206

the corresponding files in the source repo:
- https://isabelle-dev.sketis.net/source/isabelle/browse/default/src/Tools/VSCode/

looks like it's a patched vscodium + an extension, these patches can be likely added on top of the the vscodium nix package
