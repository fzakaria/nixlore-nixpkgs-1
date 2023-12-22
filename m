From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: fix darwin build
Date: Fri, 22 Dec 2023 11:29:44 +0000
Message-ID: <276030.c1867577025@nixpkgs.nixlore.dev>
In-Reply-To: <276030@nixpkgs.nixlore.dev>
References: <276030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276030#issuecomment-1867577025
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggestion: 

- run `nix run .#nixpkgs-review -- pr --post-result 276030` on darwin.
(this is assuming you have flakes enabled)
- As this is non-linux, make sure sandboxing is enabled (see checklist).
