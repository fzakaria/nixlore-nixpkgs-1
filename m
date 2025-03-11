From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 11 Mar 2025 22:23:39 +0000
Message-ID: <388463.rc1990202686@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1990188442@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1990188442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1990202686
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11306,6 +11306,8 @@ with pkgs;
>  
>    dodgy = with python3Packages; toPythonApplication dodgy;
>  
> +  dovecot_2_3 = callPackage ../by-name/do/dovecot/2_3.nix { };

ah yeah makes sense, will do!
