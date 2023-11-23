From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation from x86_64 to x86_64 with custom gcc arch/tune fails
Date: Thu, 23 Nov 2023 06:25:28 +0000
Message-ID: <268767.c1823870939@nixpkgs.nixlore.dev>
In-Reply-To: <268767@nixpkgs.nixlore.dev>
References: <268767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268767#issuecomment-1823870939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dupe of https://github.com/NixOS/nixpkgs/issues/243164

localSystem should work

https://github.com/search?q=%2Fgcc%5C.tune%2F+lang%3Anix+NOT+is%3Afork&type=code


There's a simpler way to add flags than what you're doing

https://github.com/NixOS/nixpkgs/blob/4ccb3e083b4d83964897efd1c2728b7c33b47239/pkgs/stdenv/adapters.nix#L287

https://github.com/search?q=withCFlags+lang%3Anix+NOT+is%3Afork&type=code
