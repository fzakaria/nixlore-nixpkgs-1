From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 16:31:13 +0000
Message-ID: <278003.rc1439055666@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1439053636@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1439053636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439055666
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -9,9 +9,11 @@ buildPythonPackage rec {
> [...]
>    version = "0.5.2";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-CrwXVuizm9UcMD6PrDdJfMrMx7I3yJ/jz0fujmFMWQs=";
> +  src = fetchFromGitHub {
> +    owner = "coleifer";
> +    repo = pname;

Fixed and thank you for the link.
