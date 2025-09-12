From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh got broken by Nix 2.25 or 2.26
Date: Fri, 12 Sep 2025 14:48:02 +0000
Message-ID: <400784.c3285589454@nixpkgs.nixlore.dev>
In-Reply-To: <400784@nixpkgs.nixlore.dev>
References: <400784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400784#issuecomment-3285589454
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error comes from the call:
`nix-instantiate --eval --option restrict-eval true -I . --strict --json maintainers/scripts/haskell/transitive-broken-packages.nix`
