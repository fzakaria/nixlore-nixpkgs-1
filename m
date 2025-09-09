From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Tue, 09 Sep 2025 09:54:15 +0000
Message-ID: <409479.rc2332831532@nixpkgs.nixlore.dev>
In-Reply-To: <409479.rc2332819319@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.rc2332819319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2332831532
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    krb5
> +  ];
> +
> +  buildFeatures = lib.optional with-negotiate "negotiate";
> +
> +  # To build libgssapi-sys
> +  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;

Thank you! But do you have any link with reasoning why your suggestion is better?
