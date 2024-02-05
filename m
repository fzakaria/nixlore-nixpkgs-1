From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: enable cross compilation
Date: Mon, 05 Feb 2024 14:20:37 +0000
Message-ID: <286473.c1927114750@nixpkgs.nixlore.dev>
In-Reply-To: <286473@nixpkgs.nixlore.dev>
References: <286473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286473#issuecomment-1927114750
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `nix-build --arg pkgs 'import ./. {}' ./lib/tests/release.nix` executes successfully for me locally (not merged with staging)
