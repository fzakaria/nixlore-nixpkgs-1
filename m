From: "Shavyn" <Shavyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snx-rs: 3.1.2 -> 4.4.1
Date: Thu, 05 Jun 2025 08:00:48 +0000
Message-ID: <413854.rc2128207422@nixpkgs.nixlore.dev>
In-Reply-To: <413854.rc2127224417@nixpkgs.nixlore.dev>
References: <413854@nixpkgs.nixlore.dev> <413854.rc2127224417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413854#discussion_r2128207422
X-GitHub-Login: Shavyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -45,19 +46,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>    checkFlags = [
> -    "--skip=platform::linux::net::tests::test_default_ip"
> +    "--skip=platform::linux::net::tests::test_default_ip --skip=platform::linux::tests::test_xfrm_check"
>    ];
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-E5OJVf9CkLn5mFtk4Yacs2OIvAuIw0idSs7QuTNvfgU=";
> +  cargoHash = "sha256-NcoTdu/CQRu0RuZjlngP8lTPaomEiPTcfn2hAt+YjwA=";

Added the version check on the latest commit. Thanks for pointing out the document.
