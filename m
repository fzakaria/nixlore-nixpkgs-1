From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fr24feed: init at 1.0.48-0
Date: Fri, 08 Aug 2025 06:50:04 +0000
Message-ID: <400463.rc2262088789@nixpkgs.nixlore.dev>
In-Reply-To: <400463.patch.e9e456597cbd@nixpkgs.nixlore.dev>
References: <400463@nixpkgs.nixlore.dev> <400463.patch.e9e456597cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400463#discussion_r2262088789
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fr24feed/package.nix b/pkgs/by-name/fr/fr24feed/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      extraBwrapArgs = [
> +        "--symlink $(pwd)/fr24feed.ini /etc/fr24feed.ini"
> +        "--symlink $(pwd)/fr24uat-feed.ini /etc/fr24uat-feed.ini"
> +      ];
> +    }
> +  );
> +in
> +stdenv.mkDerivation rec {

Remove `rec`
