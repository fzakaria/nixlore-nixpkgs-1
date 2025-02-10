From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Mon, 10 Feb 2025 16:44:21 +0000
Message-ID: <367176.rc1949499460@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1949499460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "blackmagic-debug";
> +    repo = "bmputil";
> +    tag = "v${version}";
> +    hash = "sha256-LKtdwQbsPNEu3EDTowOXeFmi5OHOU3kq5f5xxevBjtM=";
> +  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-32dTB5gOMgy6Fn62p68tAZB8AYwh1BAW+kwwuZPGJyM=";

```suggestion

  useFetchCargoVendor = true;
  cargoHash = "sha256-32dTB5gOMgy6Fn62p68tAZB8AYwh1BAW+kwwuZPGJyM=";

```
