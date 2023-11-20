From: "vaci" <vaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron-cpp: init at 1.42.1
Date: Mon, 20 Nov 2023 14:39:02 +0000
Message-ID: <268707.rc1399298569@nixpkgs.nixlore.dev>
In-Reply-To: <268707.rc1399184813@nixpkgs.nixlore.dev>
References: <268707@nixpkgs.nixlore.dev> <268707.rc1399184813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268707#discussion_r1399298569
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18262,6 +18262,8 @@ with pkgs;
>  
>    aeron = callPackage ../servers/aeron { };
>  
> +  aeron-cpp = callPackage ../servers/aeron-cpp { };
> +

Moved to pkgs/by-name as suggested
