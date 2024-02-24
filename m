From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcticons-sans: init at 0.580
Date: Sat, 24 Feb 2024 13:56:46 +0000
Message-ID: <278709.r1899441529@nixpkgs.nixlore.dev>
In-Reply-To: <278709@nixpkgs.nixlore.dev>
References: <278709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278709#pullrequestreview-1899441529
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval fails because the `arcticons-sans` package isn't included into a package set. You have two options here, either add a entry to `pkgs/top-level/all-packages.nix` or move the package into `pkgs/by-name/ar/arctions-sans` and rename default.nix to package.nix then it will be picked up automatically.
