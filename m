From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 12:07:38 +0000
Message-ID: <397658.rc2037194294@nixpkgs.nixlore.dev>
In-Reply-To: <397658.r2756438891@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.r2756438891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2037194294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11185,6 +11185,8 @@ with pkgs;
>  
>    rover = callPackage ../development/tools/rover { };
>  
> +  rpclib = callPackage ../development/libraries/rpclib { };

Could you switch to `pkgs/by-name/`?
