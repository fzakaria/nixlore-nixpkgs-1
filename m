From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 15:43:09 +0000
Message-ID: <297741.rc1534170996@nixpkgs.nixlore.dev>
In-Reply-To: <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev> <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#discussion_r1534170996
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sold";
> +  version = "1.11.0";

As per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
The upstream has not made any releases or attached tags, so this should be
```suggestion
  version = "0-unstable-2024-02-22";
```
