From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-utils: init at 1.2.1
Date: Mon, 01 Jul 2024 02:03:15 +0000
Message-ID: <322322.rc1660373545@nixpkgs.nixlore.dev>
In-Reply-To: <322322.rc1660309452@nixpkgs.nixlore.dev>
References: <322322@nixpkgs.nixlore.dev> <322322.rc1660309452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322322#discussion_r1660373545
X-GitHub-Login: yelite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-utils/package.nix b/pkgs/by-name/cl/cloudflare-utils/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-41TQ+St6U4exLSl4dwc1E6K8P+oqQ4m5RSI7L2/dWwI=";
> +  };
> +
> +  vendorHash = "sha256-HE6x4KSe9b9ZzcYz7sP25aTeDGU4zXgkYm/1RwYYBt4=";
> +
> +  meta = with lib; {

This makes sense. I removed `with lib;`
