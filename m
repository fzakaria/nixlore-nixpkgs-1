From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] komga: 1.15.0 -> 1.15.1
Date: Thu, 02 Jan 2025 20:44:57 +0000
Message-ID: <367281.rc1901246823@nixpkgs.nixlore.dev>
In-Reply-To: <367281.rc1895044696@nixpkgs.nixlore.dev>
References: <367281@nixpkgs.nixlore.dev> <367281.rc1895044696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367281#discussion_r1901246823
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
> @@ -32,8 +32,11 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      license = lib.licenses.mit;
> -    platforms = jdk17_headless.meta.platforms;
> -    maintainers = with lib.maintainers; [ govanify ];
> +    platforms = jdk23_headless.meta.platforms;
> +    maintainers = with lib.maintainers; [
> +      govanify
> +      tebriel
> +    ];

In a separate commit now!
