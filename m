From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: add notice for authors packaging their own projects
Date: Sun, 22 Jun 2025 13:41:38 +0000
Message-ID: <418943.rc2160352909@nixpkgs.nixlore.dev>
In-Reply-To: <418943.rc2160352176@nixpkgs.nixlore.dev>
References: <418943@nixpkgs.nixlore.dev> <418943.rc2160352176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418943#discussion_r2160352909
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -58,7 +59,7 @@ Special care has to be taken with security-critical software components. Because
>  
>  This section describes a general framework of understanding and exceptions might apply.
>  
> -Luckily it's pretty easy to maintain your own package set with Nix, which can then be added to the [Nix User Repository](https://github.com/nix-community/nur) project.
> +If the package you'd like to submit doesn't meet the criteria mentioned above, you can still maintain and distribute it to Nix users in other ways, such as including `flake.nix` (or `default.nix` if you prefer not to use flakes) in the project's repository, or submitting your package to the [Nix User Repository](https://github.com/nix-community/nur).

We _could_ also mention adding the flake to search.nixos.org, but personally i have experienced this to be slow

relevant: https://github.com/NixOS/nixos-search/pull/898
