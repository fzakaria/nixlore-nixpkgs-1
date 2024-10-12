From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eslint_d: 14.0.3 -> 14.1.1
Date: Sat, 12 Oct 2024 20:05:35 +0000
Message-ID: <348097.c2408686322@nixpkgs.nixlore.dev>
In-Reply-To: <348097@nixpkgs.nixlore.dev>
References: <348097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348097#issuecomment-2408686322
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we maybe move this to `pkgs/by-name/es/eslint_d`? It would involve renaming `default.nix` to to `package.nix` and removing explicit callPackage in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/ef3d1248f861a07d7096ddac6a28ccb9f21b38f1/pkgs/top-level/all-packages.nix#L748-L749). Beyond that everything seems fine to me
