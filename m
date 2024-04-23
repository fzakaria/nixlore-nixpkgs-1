From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Tue, 23 Apr 2024 00:02:31 +0000
Message-ID: <305444.c2071147223@nixpkgs.nixlore.dev>
In-Reply-To: <305444@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#issuecomment-2071147223
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to borgo, seems that [smpq cannot find stormlib headers on darwin](https://logs.ofborg.org/?key=nixos/nixpkgs.305444&attempt_id=4a368f24-1cb9-44d1-a0fa-100da8ece190), despite the explicit override in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/pull/305444/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22)
