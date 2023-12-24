From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.11.2 -> 0.12.0
Date: Sun, 24 Dec 2023 23:38:48 +0000
Message-ID: <276454.c1868612575@nixpkgs.nixlore.dev>
In-Reply-To: <276454@nixpkgs.nixlore.dev>
References: <276454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276454#issuecomment-1868612575
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works fine on x86_64-linux and aarch64-linux. On aarch64-darwin the linker raises an error. But this was already the case for version 0.11.2

Shouldn't this package get marked as broken on darwin if this is an expected build failure? @ck3d 
seems like [`x86_64-darwin` fails as well](https://logs.ofborg.org/?key=nixos/nixpkgs.276454&attempt_id=050ee759-2abf-42d8-9a92-55231b56e85c), I'm getting the same build error on my machine when trying to cross-build.
