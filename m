From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.dask: 2024.12.1 -> 2025.1.0; various fixes
Date: Tue, 11 Feb 2025 21:16:00 +0000
Message-ID: <381082.rc1951614523@nixpkgs.nixlore.dev>
In-Reply-To: <381082.patch.ad3aa55d737e@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev> <381082.patch.ad3aa55d737e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082#discussion_r1951614523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
> @@ -39,7 +41,6 @@ buildPythonPackage rec {
>      # cudf = [ cudf ];
>      dask = [
>        dask

Plus `dask.optional-dependencies.dataframe`
