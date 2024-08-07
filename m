From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 07 Aug 2024 23:02:51 +0000
Message-ID: <321026.rc1708067474@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1707787152@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1707787152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1708067474
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graalvm-ce/package.nix b/pkgs/by-name/gr/graalvm-ce/package.nix
> @@ -0,0 +1,2 @@
> +{ graalvmPackages }:
> +graalvmPackages.graalvm-ce

isn't it already? (basically) all-packages.nix uses `with pkgs;` at the top
