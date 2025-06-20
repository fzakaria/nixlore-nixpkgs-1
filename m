From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Fri, 20 Jun 2025 23:42:44 +0000
Message-ID: <417792.rc2159766310@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2156878866@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2156878866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2159766310
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -833,6 +833,12 @@ lib.mapAttrs mkLicense (
> [...]
>      };
>  
> +    quake3-point-release-eula = {
> +      fullName = "QUAKE III: ARENA Point Release EULA";
> +      url = "https://lvlworld.com/text/txt/point-release-EULA/essential";
> +      free = false;
> +    };
> +

Good question. I am not sure. I am not exactly the authority on this issue. 

@hexa any thoughts?
