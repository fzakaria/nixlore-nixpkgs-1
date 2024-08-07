From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 07 Aug 2024 19:54:30 +0000
Message-ID: <321026.rc1707787152@nixpkgs.nixlore.dev>
In-Reply-To: <321026@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1707787152
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graalvm-ce/package.nix b/pkgs/by-name/gr/graalvm-ce/package.nix
> @@ -0,0 +1,2 @@
> +{ graalvmPackages }:
> +graalvmPackages.graalvm-ce

These are meant to be simple aliases, temporary at that, as discussed. I did it this way so that all-packages.nix doesn't need to be let recursive as that would be a huge change potentially.
