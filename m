From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-comfy: 1.4.0 -> 2.0.0
Date: Sun, 25 Aug 2024 20:15:45 +0000
Message-ID: <336594.c2308979463@nixpkgs.nixlore.dev>
In-Reply-To: <336594@nixpkgs.nixlore.dev>
References: <336594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336594#issuecomment-2308979463
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol the `installPhase` is the one of iosevka by default: https://github.com/NixOS/nixpkgs/blob/24.05/pkgs/data/fonts/iosevka/default.nix#L117. It is exactly the same as the one I deleted except that the old directory "ttf/" is now "TTF/".
