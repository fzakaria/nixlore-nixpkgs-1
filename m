From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Mon, 14 Oct 2024 22:55:53 +0000
Message-ID: <348639.c2412474837@nixpkgs.nixlore.dev>
In-Reply-To: <348639@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#issuecomment-2412474837
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please separate the maintainer commit and the derivation addition. Also please rebase to follow commit guidelines. In short

Put the maintainer commit before your derivation commit.
Create the package in by-name and nixfmt it. Also please remove it from pkgs/top-level/all-packages.nix
