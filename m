From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-core: 9.0+rc1 -> 9.0.0
Date: Thu, 13 Mar 2025 15:21:12 +0000
Message-ID: <389454.c2721644140@nixpkgs.nixlore.dev>
In-Reply-To: <389454@nixpkgs.nixlore.dev>
References: <389454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389454#issuecomment-2721644140
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `why3`.

Good catch. Fixed an CI green again (and AFAICT, this was the only remaining thing using `coqPackages` in `pkgs/top-level/all-packages.nix`).
