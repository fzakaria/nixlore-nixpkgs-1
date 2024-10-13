From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-09-21
Date: Sun, 13 Oct 2024 17:54:59 +0000
Message-ID: <343421.rc1798471462@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421#discussion_r1798471462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -33,7 +34,16 @@ buildPythonPackage rec {
>      hash = "sha256-Qee7lUjgliG5fmUWWPm3MzpGJHUF/DXZ08UA6kkWjjk=";
>    };
>  
> -  sourceRoot = "${src.name}/${pname}";
> +  patches = [

Next time just drop the pytest.ini instead. The settings in there just make any new warning an error which is for the developers, not for us.
