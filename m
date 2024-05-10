From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Commands Segfault when Updating Nixpkgs Input in a Flake.
Date: Fri, 10 May 2024 05:56:27 +0000
Message-ID: <305640.c2103920740@nixpkgs.nixlore.dev>
In-Reply-To: <305640@nixpkgs.nixlore.dev>
References: <305640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305640#issuecomment-2103920740
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to your custom kernel. See NixOS/nix#9725.
Fixed in nix 2.21 onwards.
