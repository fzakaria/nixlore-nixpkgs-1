From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang packages do not create clang++-X symlink
Date: Fri, 22 Mar 2024 14:43:41 +0000
Message-ID: <298045.c2015256655@nixpkgs.nixlore.dev>
In-Reply-To: <298045@nixpkgs.nixlore.dev>
References: <298045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298045#issuecomment-2015256655
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I got my wires crossed: `clang` is the symlink to `clang-16`, not the other way around. Likewise, `clang++` is just a symlink to `clang-16` as well.

Will close this as I don't think this is an issue with Nix's packaging (presumably it is LLVM that configures things this way).
