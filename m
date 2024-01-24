From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Wed, 24 Jan 2024 10:43:33 +0000
Message-ID: <279769.rc1464715812@nixpkgs.nixlore.dev>
In-Reply-To: <279769.rc1453689484@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.rc1453689484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1464715812
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -588,6 +588,9 @@ with pkgs;
>  
>    crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
>  
> +  inherit (callPackage ../misc/crust { })
> +    crustFirmwareOrangePi3LTS;
> +

Interesting... In any case, this is just a nitpick. I'm okay with this as is. I don't have commit access though, you have to get someone else to merge...
