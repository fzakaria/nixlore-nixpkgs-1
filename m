From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Fri, 20 Jun 2025 23:27:28 +0000
Message-ID: <417792.rc2159758875@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2156878866@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2156878866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2159758875
X-GitHub-Login: MatthewCroughan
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

@ethancedwards8 The reason I am doing this is because I want to provide a link to the license, rather than copy-pasting the contents of the license file into nixpkgs, I think having this reference is better than having a copy of the license itself residing in the tree. What do you think?

EDIT: Oh, I am still putting the license in the tree. Maybe I shouldn't do that, in favor of just having this reference in licenses.nix? Do you think that is a valid idea?
