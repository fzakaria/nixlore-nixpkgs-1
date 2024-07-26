From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-designateclient: init at 6.0.1
Date: Fri, 26 Jul 2024 20:57:04 +0000
Message-ID: <328506.rc1693599683@nixpkgs.nixlore.dev>
In-Reply-To: <328506.rc1693588935@nixpkgs.nixlore.dev>
References: <328506@nixpkgs.nixlore.dev> <328506.rc1693588935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328506#discussion_r1693599683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23394,6 +23394,7 @@ with pkgs;
>  
>    openstackclient = with python311Packages; toPythonApplication python-openstackclient;
>    barbicanclient = with python311Packages; toPythonApplication python-barbicanclient;
> +  designateclient = with python311Packages; toPythonApplication python-designateclient;

but yeah, having that entry without a script to run is rather pointless 😂
