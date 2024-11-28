From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 07:01:18 +0000
Message-ID: <359718.rc1861610942@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1861456187@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1861456187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861610942
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12273,6 +12289,8 @@ self: super: with self; {
>  
>    pyric = callPackage ../development/python-modules/pyric { };
>  
> +  pyright = callPackage ../development/python-modules/pyright { };

Would you remove `pkgs/development/python-modules/pyright/default.nix` too?
