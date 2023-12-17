From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `klipper-firmware` fails to build when compiling for `avr` target
Date: Sun, 17 Dec 2023 12:03:53 +0000
Message-ID: <271063.c1859151629@nixpkgs.nixlore.dev>
In-Reply-To: <271063@nixpkgs.nixlore.dev>
References: <271063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271063#issuecomment-1859151629
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you add `github:` to the flake reference, you need to specify owner and repository. 
In this case, the correct command is `nix build github:NixOS/nixpkgs/8cfef69#klipper-genconf`.
For more information about the syntax: https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html#url-like-syntax
