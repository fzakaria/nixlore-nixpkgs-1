From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Mon, 01 Jul 2024 04:10:07 +0000
Message-ID: <310138.rc1660427561@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.cffcb2db7995@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.cffcb2db7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1660427561
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-ultraleap-layer/package.nix b/pkgs/by-name/op/openxr-ultraleap-layer/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "openxr-layer-ultraleap";
> +  version = "1.6.5+2486adf9.CI1130164";
> +
> +  src = fetchurl {
> +    url = "https://repo.ultraleap.com/apt/pool/main/o/openxr-layer-ultraleap/openxr-layer-ultraleap_1.6.5%2B2486adf9.CI1130164_amd64.deb";
> +    hash = "sha256-OWPJCk55DNnuA8kUmzqG0FIChSnbwBQhWRBUripM7Yo=";
> +  };
> +

```suggestion

  strictDeps = true;

```
