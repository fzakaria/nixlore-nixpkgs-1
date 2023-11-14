From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lngen: init at unstable-2023-10-17
Date: Tue, 14 Nov 2023 09:45:11 +0000
Message-ID: <267400.rc1392294822@nixpkgs.nixlore.dev>
In-Reply-To: <267400.rc1392269946@nixpkgs.nixlore.dev>
References: <267400@nixpkgs.nixlore.dev> <267400.rc1392269946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267400#discussion_r1392294822
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9991,6 +9991,8 @@ with pkgs;
>  
>    lnch = callPackage ../tools/misc/lnch { };
>  
> +  lngen = callPackage ../applications/science/logic/lngen {};

Thanks for the reviews. I moved the package :)
