From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Thu, 28 Dec 2023 22:47:40 +0000
Message-ID: <277394.rc1437910802@nixpkgs.nixlore.dev>
In-Reply-To: <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437910802
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,23 @@
> +{ buildPythonPackage, fetchPypi, lib, commandlines }:
> +
> +buildPythonPackage rec {
> +  pname = "hsh";
> +
> +  version = "1.1.0";
> +
> +  src = fetchPypi {

Can't it be built from source? The [repo](https://github.com/chrissimpkins/hsh) contains tests.
