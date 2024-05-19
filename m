From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pywal16: init at 3.5.3
Date: Sun, 19 May 2024 17:22:19 +0000
Message-ID: <312684.r2065117706@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684#pullrequestreview-2065117706
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This still needs an entry in [pkgs/top-level/python-packages.nix](pkgs/top-level/python-packages.nix) or it won't actually be accessible in Nixpkgs. If I check out this PR right now, I can't actually build the package with something like `nix-build -A python3Packages.pywal16` or `nix build '.#python3Packages.pywal16'`
