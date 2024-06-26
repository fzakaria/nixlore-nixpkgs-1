From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 11:38:48 +0000
Message-ID: <322388.c2191478274@nixpkgs.nixlore.dev>
In-Reply-To: <322388@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#issuecomment-2191478274
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix store gc` and ` nix-collect-garbage -d` for good measure, then I did `nix build .#legacyPackages.{aarch64,x86_64}-darwin.stdenv`. They both built successfully.

Are there any crash reports in Console.app?
