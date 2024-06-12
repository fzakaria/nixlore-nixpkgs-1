From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Obsidian
Date: Wed, 12 Jun 2024 11:56:47 +0000
Message-ID: <319068.c2162822391@nixpkgs.nixlore.dev>
In-Reply-To: <319068@nixpkgs.nixlore.dev>
References: <319068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319068#issuecomment-2162822391
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and now people on every branch besides nixos-unstable are able to get it (because the binaries haven't been compiled for the new hash yet on nixos-unstable?)

the other branches are still working because the versions there are older, the unstable branches are the most up-to-date branches that are built by hydra.
1.6.3 is currently only available on unstable since it has not been backported into a stable release
