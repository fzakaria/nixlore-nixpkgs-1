From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cargo vendor filterer
Date: Mon, 15 Sep 2025 05:22:50 +0000
Message-ID: <405120.rc2347902532@nixpkgs.nixlore.dev>
In-Reply-To: <405120.patch.4818ed6e878f@nixpkgs.nixlore.dev>
References: <405120@nixpkgs.nixlore.dev> <405120.patch.4818ed6e878f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405120#discussion_r2347902532
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-vendor-filterer/package.nix b/pkgs/by-name/ca/cargo-vendor-filterer/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs = with pkgs; [
> +    openssl
> +  ];
> +
> +  cargoTestFlags = [ "--no-fail-fast" ];
> +
> +  checkFlags = [
> +    "--skip=vendor_filterer::basic::default_output_folder"

Add comment with a reason why you skip this tests
