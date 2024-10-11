From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Fri, 11 Oct 2024 03:15:01 +0000
Message-ID: <347778.rc1796373246@nixpkgs.nixlore.dev>
In-Reply-To: <347778.rc1795980010@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev> <347778.rc1795980010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778#discussion_r1796373246
X-GitHub-Login: azuwis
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

After this, when you create a new release/tag, say `v0.3.0`, the [update bot](https://nix-community.org/update-bot/) will start to work, and create a version bump PR automatically.
