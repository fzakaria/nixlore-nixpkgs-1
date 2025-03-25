From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cen64: unstable-2022-10-02 -> 0-unstable-2023-05-29, fix build with gcc14
Date: Tue, 25 Mar 2025 21:05:59 +0000
Message-ID: <393091.rc2012941032@nixpkgs.nixlore.dev>
In-Reply-To: <393091.patch.d42f9fd6b91c@nixpkgs.nixlore.dev>
References: <393091@nixpkgs.nixlore.dev> <393091.patch.d42f9fd6b91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393091#discussion_r2012941032
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cen64/package.nix b/pkgs/by-name/ce/cen64/package.nix
> @@ -11,15 +11,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "cen64";
> -  version = "unstable-2022-10-02";
> +  version = "unstable-2023-05-29";

```suggestion
  version = "0-unstable-2023-05-29";
```
per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
