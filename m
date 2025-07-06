From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Sun, 06 Jul 2025 14:25:42 +0000
Message-ID: <417018.rc2188348047@nixpkgs.nixlore.dev>
In-Reply-To: <417018.rc2187650795@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.rc2187650795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2188348047
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://lehtodigital.fi/lmath/";
> +    mainProgram = "lmath";
> +
> +    license = {
> +      fullName = "L'Math software license";
> +      url = "https://lehtodigital.fi/lmath/license/";
> +      free = false;
> +      redistributable = false;

I did also ask the author of L'Math for permission to package it, and he agreed. Thanks for the review too!
