From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 17:54:00 +0000
Message-ID: <324452.c2211832284@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2211832284
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-build -E 'with import <nixpkgs> {}; qt5.callPackage ./package.nix { buildDayZLauncher = true; }'

That works fine. Is `qt5.callPackage` what packages in `pkgs/by-name/` are called by, though?

> Interesting. I didn't think to include two instances of the package. My thought was `(pkgs.arma3-unix-launcher.override { buildDayZLauncher = true; })` would do both. New nix knowledge unlocked.

I think multiple instances of the same packages works fine as long as the executables don't overlap?
