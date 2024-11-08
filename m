From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable tests under llvm
Date: Fri, 08 Nov 2024 19:18:06 +0000
Message-ID: <329979.c2465580358@nixpkgs.nixlore.dev>
In-Reply-To: <329979@nixpkgs.nixlore.dev>
References: <329979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329979#issuecomment-2465580358
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mark the nix package as broken with LLVM?

That seems an option.

> Is there a way to at least disable that functionality or test? 

Disabling a single test seems more reasonable but it would still be preferable to figure out what's wrong and try and fix it.
