From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pywal16: init at 3.5.3
Date: Sat, 18 May 2024 23:27:46 +0000
Message-ID: <312684.r2064960020@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684#pullrequestreview-2064960020
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This also has to be added to [pkgs/top-level/python-packages.nix](pkgs/top-level/python-packages.nix) or it won't actually be accessible in Nixpkgs. i.e., checking out this PR as is, `nix-build -A python3Packages.pywal16` does not work.
