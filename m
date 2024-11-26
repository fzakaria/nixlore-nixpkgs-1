From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Tue, 26 Nov 2024 22:02:22 +0000
Message-ID: <336576.c2502024456@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2502024456
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW your bash script misses a few (e.g. https://github.com/NixOS/nixpkgs/blob/2d7db58c2fddcf05871e426318941146496e8992/pkgs/applications/graphics/unigine-superposition/default.nix). A manual pass might be needed.
