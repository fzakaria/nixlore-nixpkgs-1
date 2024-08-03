From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] attract-mode: 2.6.2 -> 2.7.0-unstable-2024-08-02
Date: Sat, 03 Aug 2024 16:19:13 +0000
Message-ID: <331636.rc1702815966@nixpkgs.nixlore.dev>
In-Reply-To: <331636.patch.2e7de3ff64f5@nixpkgs.nixlore.dev>
References: <331636@nixpkgs.nixlore.dev> <331636.patch.2e7de3ff64f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331636#discussion_r1702815966
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attract-mode/package.nix b/pkgs/by-name/at/attract-mode/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    repo = "attract";
> +    rev = "6ab07d2e23a447b8cf56e927a3fe707322820024";
> +    hash = "sha256-1RmwNebFUvnbUtPNxTAFlnZK/2DCmJWAYZtP1y9xepU=";
> +  };
> +
> +  patches = [
> +    # Build Objective-C++ files with the C++ compiler
> +    # https://github.com/mickelson/attract/pull/757

Now merged; can drop patch and just update to that revision.
