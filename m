From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: fix withPackages invocation
Date: Wed, 21 Aug 2024 12:16:30 +0000
Message-ID: <331660.c2301909952@nixpkgs.nixlore.dev>
In-Reply-To: <331660@nixpkgs.nixlore.dev>
References: <331660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331660#issuecomment-2301909952
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a dumb question, but when I use `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 331660"` it should produce a shell in which I can use the binary `pulumi` right? It builds, but I don't have a binary built in the shell. Am I remembering sth wrong or is there an error here?
