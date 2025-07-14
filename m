From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.8.1 -> 2025.12.1
Date: Mon, 14 Jul 2025 14:52:18 +0000
Message-ID: <424153.c3069902144@nixpkgs.nixlore.dev>
In-Reply-To: <424153@nixpkgs.nixlore.dev>
References: <424153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424153#issuecomment-3069902144
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz the Slang repo currently has a `flake.nix` which just holds a `devShell`; would you have any interest in opening a PR adding a `defaultPackage` for `nix build` by using (some of?) the setup/patches already in Nixpkgs? Or what do you think may be the best way to go about this?
