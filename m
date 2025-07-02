From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 12:24:12 +0000
Message-ID: <419604.c3027678776@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3027678776
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it the default?

[Yes it is.](https://nix.dev/manual/nix/2.24/command-ref/conf-file.html#conf-sandbox)



> then I don't know what causes the hash difference, cuz I built from Linux too and it worked

Either you have it cached, and it will start failing if you clear the hash and try to rebuild the package, OR the derivation is non-deterministic and for some reason it leads to two different hashes on our two machines.
