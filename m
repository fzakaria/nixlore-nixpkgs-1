From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sagittarius-scheme: 0.9.10 -> 0.9.11
Date: Sat, 17 Feb 2024 18:15:56 +0000
Message-ID: <289088.rc1493380809@nixpkgs.nixlore.dev>
In-Reply-To: <289088.patch.1c0f84ab6b7f@nixpkgs.nixlore.dev>
References: <289088@nixpkgs.nixlore.dev> <289088.patch.1c0f84ab6b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289088#discussion_r1493380809
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -16,10 +16,10 @@ let platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
> [...]
>  stdenv.mkDerivation rec {
>    pname = "sagittarius-scheme";
> -  version = "0.9.10";
> +  version = "0.9.11";
>    src = fetchurl {
>      url = "https://bitbucket.org/ktakashi/${pname}/downloads/sagittarius-${version}.tar.gz";
> -    sha256 = "sha256-F2GaaYVnDAGYDlQZBGhdPDO8lbeVgn+ta6LSK0L0zNA=";
> +    sha256 = "sha256-s+xMG8xG54U55iHir79SLl9tQ8BC1CNcLDxZfvRTy2Y=";

Upstream has [re-rolled](https://bitbucket.org/ktakashi/sagittarius-scheme/issues/292/distribution-file-has-macos-stuff#comment-66463397) distfile with new sha256 checksum: `sha256-9zvlpDSrsd/QOvd65qIfp1xSliT7/aF+BsOeJuT/RU8=`.

Also while here `s/sha256/hash/`.

Thanks!
