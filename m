From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error message: ... while calling the 'head' builtin
Date: Sun, 17 Dec 2023 18:00:56 +0000
Message-ID: <274798.c1859237436@nixpkgs.nixlore.dev>
In-Reply-To: <274798@nixpkgs.nixlore.dev>
References: <274798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274798#issuecomment-1859237436
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This error message does not tell me where the error has to be fixed.

because that's impossible. in theory the evaluator could be extended to track value provenance and provide all locations where a value that ends up resolving to an error was referenced, but if that were to happen nix would be entirely unusable--not only because it'd be a lot slower and use a lot more memory, but the location trace would be so full of uninteresting locations you'd still have no chance of finding anything.
