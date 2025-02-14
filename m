From: "andrewgazelka" <andrewgazelka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Fri, 14 Feb 2025 18:30:44 +0000
Message-ID: <377842.rc1956568928@nixpkgs.nixlore.dev>
In-Reply-To: <377842.rc1951818137@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.rc1951818137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1956568928
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    openssl
> +    libgit2
> +  ];
> +
> +  meta = with lib; {

done
