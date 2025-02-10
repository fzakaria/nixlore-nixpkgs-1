From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Mon, 10 Feb 2025 15:14:49 +0000
Message-ID: <367176.rc1949292416@nixpkgs.nixlore.dev>
In-Reply-To: <367176.rc1949047325@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.rc1949047325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1949292416
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-LKtdwQbsPNEu3EDTowOXeFmi5OHOU3kq5f5xxevBjtM=";
> +  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-32dTB5gOMgy6Fn62p68tAZB8AYwh1BAW+kwwuZPGJyM=";
> +  postInstall = ''
> +    install -Dm 444 ${blackmagic.src}/driver/99-blackmagic.rules $out/lib/udev/rules.d/99-blackmagic.rules
> +  '';
> +

Please submit that as a change otherwise I'm not going to include anymore changes as it is not worth the effort imo.
