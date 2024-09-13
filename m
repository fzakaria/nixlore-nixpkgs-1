From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.readme-renderer: 43.0 -> 44.0
Date: Fri, 13 Sep 2024 03:10:16 +0000
Message-ID: <341463.rc1758111171@nixpkgs.nixlore.dev>
In-Reply-To: <341463.patch.af9b62bc3d51@nixpkgs.nixlore.dev>
References: <341463@nixpkgs.nixlore.dev> <341463.patch.af9b62bc3d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341463#discussion_r1758111171
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
> @@ -13,15 +13,15 @@
>  
>  buildPythonPackage rec {
>    pname = "readme-renderer";
> -  version = "43.0";
> +  version = "44.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
https://github.com/pypa/readme_renderer/blob/1d0497c37a6033d791c74e800590dcd0d34f6e08/pyproject.toml#L35
