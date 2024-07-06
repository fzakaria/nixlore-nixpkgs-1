From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Sat, 06 Jul 2024 03:20:33 +0000
Message-ID: <323705.c2211610986@nixpkgs.nixlore.dev>
In-Reply-To: <323705@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#issuecomment-2211610986
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted to rename the package in the PR from `less-css` to `lessc`, because there is already an alias with that name in `all-packages.nix`:

https://github.com/NixOS/nixpkgs/blob/1c9d41d25bec2126aaf151a2570efea4a950594c/pkgs/top-level/all-packages.nix#L16094
