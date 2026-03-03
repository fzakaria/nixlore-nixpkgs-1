From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Tue, 03 Mar 2026 12:32:24 +0000
Message-ID: <387010.c3990710432@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-3990710432
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current breakage seems to be (a different?) race condition. /nix/store/0dc9qz86h2a8vf9sjz4dly9a98494h1h-valkey-8.1.6 builds without breakage locally. (tested multiple times, no other load on build machine)

edit: built with `nix build --rebuild github:nixos/nixpkgs?rev=c581273b8d5b#valkey`
