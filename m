From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.weheat: 2025.4.29 -> 2025.6.10
Date: Tue, 10 Jun 2025 22:02:21 +0000
Message-ID: <415538.rc2138839996@nixpkgs.nixlore.dev>
In-Reply-To: <415538.patch.f5cd2cdb0a1c@nixpkgs.nixlore.dev>
References: <415538@nixpkgs.nixlore.dev> <415538.patch.f5cd2cdb0a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415538#discussion_r2138839996
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weheat/default.nix b/pkgs/development/python-modules/weheat/default.nix
> @@ -13,14 +13,14 @@
> [...]
>      owner = "wefabricate";
>      repo = "wh-python";
>      tag = version;
> -    hash = "sha256-z+tRxx+wtEj5cBXBVG1B5SNyvkQk2UwjH7lPgNQQ+ng=";
> +    hash = "sha256-CBW+LehZPZCHZ2zFeCOWwNAVlGcGdKQ5XgmCOv8jr5Q=";
>    };
>  
>    pythonRelaxDeps = [

This can now be dropped.
