From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromdm: init at 1.12.1
Date: Fri, 02 Aug 2024 06:36:13 +0000
Message-ID: <331678.rc1701357208@nixpkgs.nixlore.dev>
In-Reply-To: <331678.patch.066bc7b35200@nixpkgs.nixlore.dev>
References: <331678@nixpkgs.nixlore.dev> <331678.patch.066bc7b35200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331678#discussion_r1701357208
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micromdm/package.nix b/pkgs/by-name/mi/micromdm/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-hFoInkeJAd5h6UiF19YE9f6kkIZRmhVFVvUAkSkSqlM=";
> +  };
> +
> +  vendorHash = "sha256-XYrv/cjma2ZYHs2x6hSXxifuS10Xa/zUx4s5O/OMLf4=";
> +
> +  meta = {
> +    description = "A Mobile Device Management server for Apple Devices, focused on giving you all the power through an API";

```suggestion
    description = "Mobile Device Management server for Apple Devices, focused on giving you all the power through an API";
```
