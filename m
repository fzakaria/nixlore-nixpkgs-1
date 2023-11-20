From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brill: init at 4.000.073
Date: Mon, 20 Nov 2023 07:12:32 +0000
Message-ID: <267038.r1739085123@nixpkgs.nixlore.dev>
In-Reply-To: <267038@nixpkgs.nixlore.dev>
References: <267038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267038#pullrequestreview-1739085123
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thanks for your contribution. Currently,  your package isn't referenced anywhere and thus won't be build. Please add it in `pkgs/top-level/all-packages.nix` or, even better, to `pkgs/by-name`. You can find additional explanation in the [Readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) of that directory.
