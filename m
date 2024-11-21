From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longhornctl: init at 1.7.2
Date: Thu, 21 Nov 2024 17:50:46 +0000
Message-ID: <357935.rc1852605339@nixpkgs.nixlore.dev>
In-Reply-To: <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
References: <357935@nixpkgs.nixlore.dev> <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357935#discussion_r1852605339
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/longhornctl/package.nix b/pkgs/by-name/lo/longhornctl/package.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, nixosTests
> +,
> +}:

We don't format lists like this anymore; please reformat with `nixfmt-rfc-style`
