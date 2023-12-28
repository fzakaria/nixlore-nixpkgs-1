From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Thu, 28 Dec 2023 23:07:06 +0000
Message-ID: <277394.rc1437915115@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437910802@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437910802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437915115
X-GitHub-Login: lucasew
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

I guess yes, but then there are extra steps to make r-ryantm automate it all
