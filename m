From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Mon, 25 Mar 2024 14:56:18 +0000
Message-ID: <297449.c2018196504@nixpkgs.nixlore.dev>
In-Reply-To: <297449@nixpkgs.nixlore.dev>
References: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449#issuecomment-2018196504
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AThilenius seeing that two different people had trouble with it, I updated the snippet to only have two quotes. The third quote is needed for escaping if the code is written in a `nix` file.

> bash is right up there with [brainf***](https://en.wikipedia.org/wiki/Brainfuck) in terms of readability.

At least the latter is predictable 🥲
