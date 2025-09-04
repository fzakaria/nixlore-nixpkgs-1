From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsql-injection: init at 0.112
Date: Thu, 04 Sep 2025 10:02:42 +0000
Message-ID: <398510.rc2321505640@nixpkgs.nixlore.dev>
In-Reply-To: <398510.rc2321422843@nixpkgs.nixlore.dev>
References: <398510@nixpkgs.nixlore.dev> <398510.rc2321422843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398510#discussion_r2321505640
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsql-injection/package.nix b/pkgs/by-name/js/jsql-injection/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +    copyDesktopItems
> +  ];
> +
> +  dontUnpack = true;
> +

I understood i will resolve this as soon as possible
