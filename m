From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Thu, 12 Sep 2024 08:27:37 +0000
Message-ID: <263120.rc1756387778@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.d909e89b6d6c@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.d909e89b6d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1756387778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -1,40 +1,37 @@
> [...]
> +  libXext,
> +  libX11,
> +  IOKit,
> +}:
>  stdenv.mkDerivation rec {
> -  version = "0.8";
> +  version = "1.3";
>    pname = "spacenavd";

```suggestion
  pname = "spacenavd";
  version = "1.3";
```
