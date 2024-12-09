From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltex-ls-plus: init at 18.2.0
Date: Mon, 09 Dec 2024 00:01:37 +0000
Message-ID: <357814.rc1875104885@nixpkgs.nixlore.dev>
In-Reply-To: <357814.patch.231bf6e2d020@nixpkgs.nixlore.dev>
References: <357814@nixpkgs.nixlore.dev> <357814.patch.231bf6e2d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357814#discussion_r1875104885
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ltex-ls-plus";
> +  version = "18.2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ltex-plus/ltex-ls-plus/releases/download/${version}/ltex-ls-plus-${version}.tar.gz";
> +    sha256 = "sha256-8qxeaVGd2r3SLerCgHSpQWFbXhIngV2cdv/jWN7HHOE=";
> +  };

```suggestion
  version = "18.3.0";

  src = fetchurl {
    url = "https://github.com/ltex-plus/ltex-ls-plus/releases/download/${version}/ltex-ls-plus-${version}.tar.gz";
    sha256 = "sha256-TV8z8nYz2lFsL86yxpIWDh3hDEZn/7P0kax498oicls=";
  };
```
