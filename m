From: "peterldowns" <peterldowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Thu, 10 Oct 2024 19:29:34 +0000
Message-ID: <347778.rc1795980010@nixpkgs.nixlore.dev>
In-Reply-To: <347778.patch.f594aa0398ef@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev> <347778.patch.f594aa0398ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778#discussion_r1795980010
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
> @@ -1,33 +1,46 @@
> [...]
> +    rev = "7d6b4c501ee448dc2e5c123aa4c6d9db44a6dd12";
> +    hash = srcHash;
>    };
> +  inherit vendorHash;
>  
> -  vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
> -
> -  passthru.updateScript = unstableGitUpdater {

I couldn't figure out how to use this or make it work, so I removed it.
