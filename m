From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: dynamically pick LLVM version
Date: Thu, 04 Jan 2024 18:14:51 +0000
Message-ID: <278678.c1877552626@nixpkgs.nixlore.dev>
In-Reply-To: <278678@nixpkgs.nixlore.dev>
References: <278678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278678#issuecomment-1877552626
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 4 Jan 2024, sternenseemann wrote:

> We are not binding it to the most recent LLVM version. We are simply 
> dispatching to the LLVM version matching the major version of llvm-ffi. 
> I. e. the update to LLVM 17 will only happen when you release llvm-ffi 
> == 17.*.

I see. I would still prefer to select LLVM version manually, because 
chances are good that I can always select the preferred Nix LLVM version 
using a Cabal flag.
