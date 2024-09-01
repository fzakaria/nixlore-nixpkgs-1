From: "Banh-Canh" <Banh-Canh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netfetch: init at 5.2.10
Date: Sun, 01 Sep 2024 06:28:54 +0000
Message-ID: <338698.rc1739985154@nixpkgs.nixlore.dev>
In-Reply-To: <338698.rc1739940079@nixpkgs.nixlore.dev>
References: <338698@nixpkgs.nixlore.dev> <338698.rc1739940079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338698#discussion_r1739985154
X-GitHub-Login: Banh-Canh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netfetch/package.nix b/pkgs/by-name/ne/netfetch/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "deggja";
> +    repo = "netfetch";
> +    rev = "${version}";
> +    hash = "sha256-N3wKpWdG92cXH0TwAkcsld9TRrfPRkbw0uZY/X4d+xk=";
> +  };
> +
> +  vendorHash = "sha256-/Em3hx5tiQjThLBPJDHGsqxUV3eXeymJ5pY9c601OW0=";
> +  proxyVendor = true;

I encountered this issue: https://github.com/NixOS/nixpkgs/issues/203039
Due to the main project making use of go workplaces. Any other way i can get around it ?
