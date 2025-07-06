From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] Pile of assorted fixes found while rebuilding my flake
Date: Sun, 06 Jul 2025 11:08:17 +0000
Message-ID: <422890.rc2188165554@nixpkgs.nixlore.dev>
In-Reply-To: <422890.rc2188162689@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev> <422890.rc2188162689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890#discussion_r2188165554
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -59,6 +59,10 @@ buildPythonPackage rec {
>      hash = "sha256-OZ7guV/uxa3jGesAh+ubrFjQSNVp5ImfXfPAQxagTj0=";
>    };
>  
> +  patches = [
> +    ./avx512.patch

Upstream is on an even newer Rust nightly.
