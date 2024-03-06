From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.bumps: 0.9.1 -> 0.9.2
Date: Wed, 06 Mar 2024 13:57:11 +0000
Message-ID: <293727.rc1514530902@nixpkgs.nixlore.dev>
In-Reply-To: <293727.patch.578d9477226d@nixpkgs.nixlore.dev>
References: <293727@nixpkgs.nixlore.dev> <293727.patch.578d9477226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293727#discussion_r1514530902
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
> @@ -7,14 +7,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-J8NeV9FCUC5dLkosBzVrovxiJJbeuj8Xc50NGEI9Bms=";
> +    hash = "sha256-PhoxjnkeLGL8vgEp7UubXKlS8p44TUkJ3c4SqRjKFJA=";
>    };
>  
>    propagatedBuildInputs = [

Dependency on `six` should be dropped.
