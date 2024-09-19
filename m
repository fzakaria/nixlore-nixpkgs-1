From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Correct `enable-profiler` `linux` check
Date: Thu, 19 Sep 2024 21:51:17 +0000
Message-ID: <343059.c2362265358@nixpkgs.nixlore.dev>
In-Reply-To: <343059@nixpkgs.nixlore.dev>
References: <343059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343059#issuecomment-2362265358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc` is in `release-cross.nix` but it seems it'll only rebuild the bsd's as they're the only non-linux which uses `common`
