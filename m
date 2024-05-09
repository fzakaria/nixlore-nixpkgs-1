From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Thu, 09 May 2024 16:21:31 +0000
Message-ID: <308157.rc1595680711@nixpkgs.nixlore.dev>
In-Reply-To: <308157.rc1594794828@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.rc1594794828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1595680711
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -15,8 +15,10 @@ buildPythonPackage rec {
>      sha256 = "70d05ec8dc568f42e70fc919a442e0daadc2a905a1cfb7ca77f549d49d6e7801";
>    };
>  
> +

Will keep this in mind for further PRs
