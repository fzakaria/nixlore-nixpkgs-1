From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: init at 0.1.0
Date: Wed, 21 Feb 2024 10:31:25 +0000
Message-ID: <290344.rc1497275869@nixpkgs.nixlore.dev>
In-Reply-To: <290344.rc1497194949@nixpkgs.nixlore.dev>
References: <290344@nixpkgs.nixlore.dev> <290344.rc1497194949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290344#discussion_r1497275869
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, cairo
> +, pango
> +, unstableGitUpdater
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hyprlock";
> +  version = "0-unstable-2024-02-20";

<https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming>
