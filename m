From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haylxon: init at 1.0.0
Date: Sat, 20 Jul 2024 13:51:20 +0000
Message-ID: <328651.rc1685440319@nixpkgs.nixlore.dev>
In-Reply-To: <328651.rc1685432032@nixpkgs.nixlore.dev>
References: <328651@nixpkgs.nixlore.dev> <328651.rc1685432032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328651#discussion_r1685440319
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxn/package.nix b/pkgs/by-name/hx/hxn/package.nix

❓ Out of curiosity: Could `pname` in `fetchCrate` differ from `pname` `buildRustPackage`? Not sure if it makes sense…
