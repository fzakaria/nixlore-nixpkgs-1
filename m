From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: refactor
Date: Sat, 02 Mar 2024 13:57:08 +0000
Message-ID: <292790.rc1509970163@nixpkgs.nixlore.dev>
In-Reply-To: <292790.patch.9ab8e8dd4c9f@nixpkgs.nixlore.dev>
References: <292790@nixpkgs.nixlore.dev> <292790.patch.9ab8e8dd4c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292790#discussion_r1509970163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -59,14 +81,19 @@ buildPythonPackage rec {
> [...]
> +  ];
>  
>    meta = with lib; {
> -    homepage = "https://github.com/ReFirmLabs/binwalk";
>      description = "A tool for searching a given binary image for embedded files";
> -    maintainers = [ maintainers.koral ];
> +    homepage = "https://github.com/ReFirmLabs/binwalk";
> +    changelog = "";

empty
