From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Tue, 02 Dec 2025 17:17:04 +0000
Message-ID: <423945.rc2582141626@nixpkgs.nixlore.dev>
In-Reply-To: <423945.rc2582030478@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.rc2582030478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2582141626
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  manifest = fetchurl {
> +    url = "https://github.com/regina-normal/regina/releases/download/regina-${finalAttrs.version}/SHA256SUMS-signed.txt";
> +    hash = "sha256-uXbyHnmkosMg2/9ikNaN7vKA2IZSxSGg2TdimD/YsXU=";
> +  };
> +
> +  # Benjamin Burton's PGP key
> +  publicKey = ./publickey.asc;

I mostly copied the code from `sparrow`, and I wasn't sure if it was the "right" way, so thanks for improving it!
