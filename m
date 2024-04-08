From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Mon, 08 Apr 2024 19:20:23 +0000
Message-ID: <302422.rc1556343174@nixpkgs.nixlore.dev>
In-Reply-To: <302422.rc1555090814@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.rc1555090814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1556343174
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
> @@ -88,8 +70,8 @@ let
>    };
>  
>  in buildFHSEnv {
> -  name = pname;
> -  inherit meta;
> +  pname = pname;
> +  inherit version;

done
