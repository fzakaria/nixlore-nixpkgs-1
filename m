From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Thu, 04 Jan 2024 10:46:16 +0000
Message-ID: <278412.rc1441599199@nixpkgs.nixlore.dev>
In-Reply-To: <278412.r1803911006@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.r1803911006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1441599199
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18452,6 +18452,8 @@ with pkgs;
>  
>    aws-adfs = with python3Packages; toPythonApplication aws-adfs;
>  
> +  brainflow = callPackage ../development/libraries/brainflow { };

Use `pkgs/by-name` instead.
