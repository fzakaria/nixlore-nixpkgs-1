From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 04:14:24 +0000
Message-ID: <386060.rc1980660541@nixpkgs.nixlore.dev>
In-Reply-To: <386060.patch.f6128c605016@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev> <386060.patch.f6128c605016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#discussion_r1980660541
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
> @@ -4,6 +4,7 @@ import ../make-test-python.nix (
>      lib,
>  
>      lts ? true,
> +    appArmor ? false,

Since you'll be in here anyway, please put this with the other test variants in alphabetical order. Thankd
