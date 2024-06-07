From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 10:18:12 +0000
Message-ID: <317959.c2154539722@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2154539722
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for calling this out, @sternenseemann, very much appreciated! While working on the changes I focused on the created diffs and did not think about generated nix files.

I've reworked this PR to omit changes to the following generated files:
* pkgs/development/haskell-modules/hackage-packages.nix
* pkgs/development/compilers/elm/packages/node/node-packages.nix
* pkgs/development/lua-modules/generated-packages.nix
* pkgs/development/node-packages/node-packages.nix
* pkgs/misc/base16-builder/node-packages-generated.nix
