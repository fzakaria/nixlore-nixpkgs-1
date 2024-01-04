From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 16:25:38 +0000
Message-ID: <278454.c1877390122@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1877390122
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi if you move it from `pkgs/servers/web-apps/mealie/default.nix` to `pkgs/by-name/me/mealie/package.nix` and remove it from `top-level/all-packages.nix` then you shouldn't get an error.

The point of `pkgs/by-name` is that they are automatically `callPackage`d, so no need to do it explicitly.
