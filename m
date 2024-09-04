From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix-direnv`: 3.0.5 -> 3.0.6
Date: Wed, 04 Sep 2024 18:20:18 +0000
Message-ID: <339358.c2329705793@nixpkgs.nixlore.dev>
In-Reply-To: <339358@nixpkgs.nixlore.dev>
References: <339358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339358#issuecomment-2329705793
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear The NixOS module should still be able to do that — the `nix` argument is still defined and used here:

https://github.com/NixOS/nixpkgs/blob/ea8ab50f9e8c3f782145124ca48ffa6a225e0504/pkgs/by-name/ni/nix-direnv/package.nix#L65
