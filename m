From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 14:46:45 +0000
Message-ID: <320189.c2194925466@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2194925466
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Standalone packages are built using `pkgs.callPackage`. Use that for testing

No, pkgs/by-name already handles callPackage-ing, and outside of that, the callPackage-ing is done in the appropriate pkgs/top-level/*.nix files. We really need to just stick to using `nix-build -A <attribute>` here.

Also, I'd appreciate not providing misleading and duplicate feedback on the PR, as this will cause more confusion and frustration.
