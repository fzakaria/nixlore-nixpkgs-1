From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sun, 28 Jul 2024 22:16:36 +0000
Message-ID: <324452.rc1694346918@nixpkgs.nixlore.dev>
In-Reply-To: <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1694346918
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix

please rebase on `master` and format with nixfmt as per https://github.com/NixOS/nixpkgs/actions/runs/10134732520/job/28021315616?pr=324452:

> Please run the following in `nix-shell`:
nixfmt 'pkgs/by-name/ar/arma3-unix-launcher/package.nix'
