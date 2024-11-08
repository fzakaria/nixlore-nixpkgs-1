From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross aarch64 sudo
Date: Fri, 08 Nov 2024 17:53:36 +0000
Message-ID: <354544.c2465432306@nixpkgs.nixlore.dev>
In-Reply-To: <354544@nixpkgs.nixlore.dev>
References: <354544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354544#issuecomment-2465432306
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debuging this is a nightmare because https://github.com/NixOS/nixpkgs/blob/fce5494864ddbe25b10f484811a053012d188e1b/pkgs/tools/security/sudo/default.nix#L42 seems to break `nix-shell`! Commenting it out, I can get an environment where the build fails
