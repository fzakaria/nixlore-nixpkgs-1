From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 2.3.6 -> 2.3.7
Date: Wed, 25 Jun 2025 09:47:28 +0000
Message-ID: <419511.c3004137013@nixpkgs.nixlore.dev>
In-Reply-To: <419511@nixpkgs.nixlore.dev>
References: <419511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419511#issuecomment-3004137013
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why there is such a big difference between the gha eval and local eval.

cc @wolfgangwalther @infinisil in case this is not on your radar at all. Skimming a bit it seems the main difference between nixpkgs-review and GHA eval is invoking `nix-env` with chunking? ref https://github.com/NixOS/nixpkgs/commit/fbbe972898fc2
