From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-iam-policy-validator: init at 0.0.9
Date: Fri, 04 Jul 2025 08:29:13 +0000
Message-ID: <421547.rc2184728176@nixpkgs.nixlore.dev>
In-Reply-To: <421547.patch.7ea663a055c9@nixpkgs.nixlore.dev>
References: <421547@nixpkgs.nixlore.dev> <421547.patch.7ea663a055c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421547#discussion_r2184728176
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-iam-policy-validator/package.nix b/pkgs/by-name/te/terraform-iam-policy-validator/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
