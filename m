From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: 6.58 -> 7.21.01
Date: Tue, 16 Sep 2025 09:53:25 +0000
Message-ID: <369799.rc2351745098@nixpkgs.nixlore.dev>
In-Reply-To: <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
References: <369799@nixpkgs.nixlore.dev> <369799.patch.155220903f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369799#discussion_r2351745098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -2,36 +2,41 @@
> [...]
> -    sha256 = "sha256-AIaPzYavbBlJyi9arZN8HTmUXM7Tef0SIfE07PmV9Oo=";
> +    hash = "sha256-Xj9GTNVuRddu3YQtXD/+yM/MNMxXUkfprtIFAm9SnA4=";
>    };
>  
> -  sourceRoot = "${src.name}/src";
> +  build-system = [ python3.pkgs.hatchling ];
>  
>    propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
```
