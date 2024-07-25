From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Thu, 25 Jul 2024 18:35:06 +0000
Message-ID: <318034.c2251160452@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2251160452
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek That's a strange failure, could you post the `nix log` of `/nix/store/yr237v031vhn8qwzivg4p2mjh6581nyk-llvm-18.1.8.drv`? It looks almost like clang panicked.
