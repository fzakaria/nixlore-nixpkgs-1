From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: downgrade nodejs
Date: Sat, 16 Nov 2024 13:29:05 +0000
Message-ID: <356459.c2480561112@nixpkgs.nixlore.dev>
In-Reply-To: <356459@nixpkgs.nixlore.dev>
References: <356459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356459#issuecomment-2480561112
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I won't override nodejs in all-packages and instead directly use `nodejs_22` in the package.



FWIW it's already done on `staging`: https://github.com/NixOS/nixpkgs/blob/3a60581f55ed610e1e1f837e30c3cfc968cd839d/pkgs/top-level/all-packages.nix#L4299
