From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Fri, 31 Jan 2025 22:35:12 +0000
Message-ID: <367176.rc1938055261@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1938055261
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "blackmagic-debug";
> +    repo = "bmputil";
> +    tag = "v${version}";
> +    hash = "sha256-LKtdwQbsPNEu3EDTowOXeFmi5OHOU3kq5f5xxevBjtM=";
> +  };
> +  cargoHash = "sha256-iRaNpQ/XG++7nSzzBI9C/yamGci1vnPiq8weMjkg9Sw=";

Consider using `useFetchCargoVendor = true;`
(This will change `cargoHash`)
