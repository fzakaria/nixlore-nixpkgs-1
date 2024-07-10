From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 11:49:58 +0000
Message-ID: <320189.r2168842541@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#pullrequestreview-2168842541
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I would encourage to use the specific version of nixfmt enforced by CI. The easiest way to do so is run `nix-shell` in your local clone, and then `nixfmt` should be available in your shell.
