From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsda-doom: init at 0.27.5
Date: Tue, 19 Dec 2023 00:32:19 +0000
Message-ID: <275291.rc1430781248@nixpkgs.nixlore.dev>
In-Reply-To: <275291.r1787912396@nixpkgs.nixlore.dev>
References: <275291@nixpkgs.nixlore.dev> <275291.r1787912396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275291#discussion_r1430781248
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37364,6 +37364,8 @@ with pkgs;
>  
>    ### GAMES/DOOM-PORTS
>  
> +  dsda-doom = callPackage ../games/doom-ports/dsda-doom { };

Use [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) to avoid editing this file
