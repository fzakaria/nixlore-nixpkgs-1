From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator: 0.19.0 -> 0.20.0
Date: Wed, 21 May 2025 13:59:55 +0000
Message-ID: <406486.r2857856403@nixpkgs.nixlore.dev>
In-Reply-To: <406486@nixpkgs.nixlore.dev>
References: <406486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406486#pullrequestreview-2857856403
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK `buildGoModule` should be overridden at `pkgs/top-level/all-packages.nix` to preserve the interface.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults
