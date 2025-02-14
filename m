From: "andrewgazelka" <andrewgazelka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Fri, 14 Feb 2025 18:30:30 +0000
Message-ID: <377842.rc1956568715@nixpkgs.nixlore.dev>
In-Reply-To: <377842.rc1956567770@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.rc1956567770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1956568715
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    libgit2
> +  ];
> +
> +  meta = {
> +    description = "A CLI tool for ghbountybot";

done
