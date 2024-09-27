From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asm-lsp: add support for darwin
Date: Fri, 27 Sep 2024 01:37:10 +0000
Message-ID: <344556.c2378236366@nixpkgs.nixlore.dev>
In-Reply-To: <344556@nixpkgs.nixlore.dev>
References: <344556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344556#issuecomment-2378236366
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 344556` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- asm-lsp

>error: linking with `/nix/store/kk0zkxvj9k09ra65gg9pzd9mlzykbxps-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
┃        >   |
┃        >   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/k0gmnf9jhkmdgbc843qxfds7wga1i43c-rustc-1.80.1/lib/rustlib/x86_64-apple-darwin/bin:/nix/store/k0gmnf9jhkmdgbc843qxfds7wga1i43c-rustc-1.80.1/lib/rustlib…
┃        >   = note: ld: framework not found SystemConfiguration
┃        >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
