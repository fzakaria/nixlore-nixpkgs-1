From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nodePackages` not searchable
Date: Sat, 25 Jan 2025 15:21:26 +0000
Message-ID: <376662.c2614000417@nixpkgs.nixlore.dev>
In-Reply-To: <376662@nixpkgs.nixlore.dev>
References: <376662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376662#issuecomment-2614000417
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably due to `nodePackages` being marked with `dontRecurseIntoAttrs`: https://github.com/NixOS/nixpkgs/blob/33357d6671ac3d6e0816b10755c2257f40c311a1/pkgs/top-level/all-packages.nix#L4108
