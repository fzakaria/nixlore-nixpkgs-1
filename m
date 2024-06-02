From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/aliases: Clean up outdated Nix aliases
Date: Sun, 02 Jun 2024 13:28:01 +0000
Message-ID: <316664.c2143854476@nixpkgs.nixlore.dev>
In-Reply-To: <316664@nixpkgs.nixlore.dev>
References: <316664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316664#issuecomment-2143854476
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would also convert `nixFlakes`, `nixStable` and `nix_2_3` to `throw` but that is not backportable.
