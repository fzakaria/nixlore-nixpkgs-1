From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Tue, 31 Oct 2023 08:37:10 +0000
Message-ID: <262690.c1786745087@nixpkgs.nixlore.dev>
In-Reply-To: <262690@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#issuecomment-1786745087
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Mon, 30 Oct 2023, Dennis Gosnell wrote:

> @thielema I think I remember seeing various comments about this, but 
> could you remind me why this is necessary again?

Here is the previous discussion:
   https://github.com/NixOS/nixpkgs/pull/227424

> Could you also write it as a comment in the source code so that the next 
> person that finds this will know what is up?

You mean I should add notes to the llvm-ffi package as released to 
Hackage? Would it help to add a default.nix file to the llvm-ffi Cabal 
package?
