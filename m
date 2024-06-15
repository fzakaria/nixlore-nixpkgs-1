From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sat, 15 Jun 2024 12:05:46 +0000
Message-ID: <319153.c2169398859@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2169398859
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not too familiar with embedded architectures and their linking so I think I will drop that commit and let someone else handle it, it isn't related to the wasm32 thing anyway. With this PR the support for wasm32 doesn't make it possible to statically link to C libraries so for now it is dynamic (as It uses stdenvNoCC and the build's rustc). In the future I will look into supporting normal stdenv too (if wasm32-unknown-unknown even supports that?)
