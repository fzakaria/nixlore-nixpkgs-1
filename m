From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas: fix static build
Date: Thu, 27 Feb 2025 03:51:47 +0000
Message-ID: <372600.c2686788032@nixpkgs.nixlore.dev>
In-Reply-To: <372600@nixpkgs.nixlore.dev>
References: <372600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372600#issuecomment-2686788032
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst It looks like this was reverted somehow? It was working for me but now blas is back to being broken for me. I have no idea how to navigate the history that would've lead it it being reverted, but the line in question appears to have not changed in five years: https://github.com/FliegendeWurst/nixpkgs/blame/staging/pkgs/by-name/bl/blas/package.nix
