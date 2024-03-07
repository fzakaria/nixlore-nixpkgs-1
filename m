From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.nix_2_{3,18,19}: address CVE-2024-27297
Date: Thu, 07 Mar 2024 12:49:54 +0000
Message-ID: <294031.c1983441833@nixpkgs.nixlore.dev>
In-Reply-To: <294031@nixpkgs.nixlore.dev>
References: <294031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294031#issuecomment-1983441833
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the pin here is intentional (EDIT: indeed, the package requires Nix >=2.4 && <2.17). Note that `haskellPackages.hercules-ci-cnix-store` is a dependency of the release-critical `cachix`.

https://github.com/NixOS/nixpkgs/blob/97f8759acbdd4ea6d6be721c543dd7e09f6391e7/pkgs/development/haskell-modules/configuration-nix.nix#L1097-L1105
