From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable tests under llvm
Date: Fri, 08 Nov 2024 18:14:37 +0000
Message-ID: <329979.c2465473724@nixpkgs.nixlore.dev>
In-Reply-To: <329979@nixpkgs.nixlore.dev>
References: <329979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329979#issuecomment-2465473724
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're disabling tests I would also mark it as unsupported

Mark the nix package as broken with LLVM?

> Not to mention if the tests are broken, users may also encounter brokenness if they tried to use it.

The only test which is broken is with remote builders using CA derivations. Is there a way to at least disable that functionality or test? I tried a bunch of stuff with the LLVM built Nix and everything works just fine.
