From: "thehabbos007" <thehabbos007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Fri, 14 Jun 2024 09:53:37 +0000
Message-ID: <319153.c2167674458@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2167674458
X-GitHub-Login: thehabbos007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in to say I've also been looking at cross compilation improvements. It's nice to see there is more people working on this/needing this. We have applied the following changes locally for cross compilation with crate2nix

https://github.com/NixOS/nixpkgs/pull/317755
https://github.com/NixOS/nixpkgs/pull/319782
