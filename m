From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update py3dns
Date: Fri, 25 Oct 2024 18:28:03 +0000
Message-ID: <351242.rc1817181150@nixpkgs.nixlore.dev>
In-Reply-To: <351242.rc1817164783@nixpkgs.nixlore.dev>
References: <351242@nixpkgs.nixlore.dev> <351242.rc1817164783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351242#discussion_r1817181150
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11224,7 +11224,7 @@ self: super: with self; {
>  
>    pydmd = callPackage ../development/python-modules/pydmd { };
>  
> -  pydns = callPackage ../development/python-modules/py3dns { };
> +  py3dns = callPackage ../development/python-modules/py3dns { };

done to the best of my ability.
