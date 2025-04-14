From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-language-server: init at 0.3.4
Date: Mon, 14 Apr 2025 17:19:35 +0000
Message-ID: <398544.rc2042589257@nixpkgs.nixlore.dev>
In-Reply-To: <398544.rc2042064409@nixpkgs.nixlore.dev>
References: <398544@nixpkgs.nixlore.dev> <398544.rc2042064409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398544#discussion_r2042589257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "docker-language-server";
> +    rev = "v${version}";
> +    hash = "sha256-st7ZsifOJy2se0dgJHtonMSQC1hO8z3yhPYJ4H5nqAk=";
> +  };
> +
> +  vendorHash = "sha256-Odyc1pGp52f8S2bXT7v4Rpk2H3vxr+DghsNcFUVU62k=";
> +
> +  doCheck = false;

That's better than nothing and good enough. Thanks!
