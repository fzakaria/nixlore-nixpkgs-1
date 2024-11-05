From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU-cobol is not providing binaries
Date: Tue, 05 Nov 2024 11:59:58 +0000
Message-ID: <353642.c2456983828@nixpkgs.nixlore.dev>
In-Reply-To: <353642@nixpkgs.nixlore.dev>
References: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642#issuecomment-2456983828
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. It seems the gnu-cobol package is a bit finicky with its outputs for the reason mentioned in the source. Try specifying the build output directly:
> 
> ```nix
> nativeBuildInputs = [ gnu-cobol.bin ];
> ```
> 
> You can do the same in a shell
> 
> ```shell
> nix-shell -p gnu-cobol.bin
> ```

That worked, thank you a lot
