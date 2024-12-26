From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] miniforge: added default.nix
Date: Thu, 26 Dec 2024 19:35:12 +0000
Message-ID: <368381.r2523441761@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381#pullrequestreview-2523441761
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You will need to add the package within `pkgs/top-level/python-package.nix` in order for your derivation to be accessible through `nix-build -A python3Packages.miniforge`
