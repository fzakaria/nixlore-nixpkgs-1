From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 02:35:17 +0000
Message-ID: <292694.c1974222451@nixpkgs.nixlore.dev>
In-Reply-To: <292694@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#issuecomment-1974222451
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution! Please review the contributing.md and pkgs/readme.md, as currently this does not follow the contribution guidelines (e.g. license, description, commit message).

Also I find the derivation itself to not make sense nor follow common patterns in nixpkgs.

I'll mark the PR as draft for now.

> nixpkgs typically builds things from source, just downloading an executable isn't the same as a proper nix derivation.

Downloading binaries is not preferred, but is allowed for unfree packages (and the `meta.sourceProvenance` should be marked accordingly).
