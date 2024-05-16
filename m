From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 19:30:59 +0000
Message-ID: <312273.r2061712624@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#pullrequestreview-2061712624
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`src.hash` has to be updated too.

Some options to calculate the hash:
- https://github.com/nix-community/nurl
- https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-store-prefetch-file.html
