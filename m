From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: use pytest-benchmark to disable benchmarks
Date: Thu, 14 Mar 2024 13:08:40 +0000
Message-ID: <295857.rc1524848726@nixpkgs.nixlore.dev>
In-Reply-To: <295857.patch.f13af94a1fab@nixpkgs.nixlore.dev>
References: <295857@nixpkgs.nixlore.dev> <295857.patch.f13af94a1fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295857#discussion_r1524848726
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -234,18 +234,19 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>    nativeInstallCheckInputs = with python3.pkgs; [
>      pytestCheckHook
> +    pytest-benchmark

Why adding pytest-benchmark to build inputs at the moment when we want to disable it ?
