From: "seabass-labrax" <seabass-labrax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rubocop does not run on nixos-24.05
Date: Thu, 14 Nov 2024 15:51:50 +0000
Message-ID: <355927.c2476768288@nixpkgs.nixlore.dev>
In-Reply-To: <355927@nixpkgs.nixlore.dev>
References: <355927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355927#issuecomment-2476768288
X-GitHub-Login: seabass-labrax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news; already fixed in 5ba6bb7ad9710e6aeb9a2b23d45d24ed5055d59a. Tested working with `nix run github:NixOS/nixpkgs/nixos-unstable#pkgs.rubocop`.
