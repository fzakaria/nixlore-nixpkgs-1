From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brainflow: init at 5.11.0
Date: Sat, 06 Jan 2024 02:40:08 +0000
Message-ID: <278412.rc1443568740@nixpkgs.nixlore.dev>
In-Reply-To: <278412.rc1441599199@nixpkgs.nixlore.dev>
References: <278412@nixpkgs.nixlore.dev> <278412.rc1441599199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278412#discussion_r1443568740
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18452,6 +18452,8 @@ with pkgs;
>  
>    aws-adfs = with python3Packages; toPythonApplication aws-adfs;
>  
> +  brainflow = callPackage ../development/libraries/brainflow { };

Done.
