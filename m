From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sql-connector: drop bad patch, relax thrift dep
Date: Fri, 06 Dec 2024 09:29:37 +0000
Message-ID: <352698.rc1872925257@nixpkgs.nixlore.dev>
In-Reply-To: <352698.patch.f12daedb13ab@nixpkgs.nixlore.dev>
References: <352698@nixpkgs.nixlore.dev> <352698.patch.f12daedb13ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352698#discussion_r1872925257
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
> @@ -33,16 +32,9 @@ buildPythonPackage rec {
>      hash = "sha256-8q5qWN+i2mGbzXvkop/G6mjZegzZ/6kr1Fl7FaHwLYA=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "fix-pandas.patch";
> -      url = "https://patch-diff.githubusercontent.com/raw/databricks/databricks-sql-python/pull/416.patch";

(this was merged and is now included in the packaged version)
