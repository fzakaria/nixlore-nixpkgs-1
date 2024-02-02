From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:49:10 +0000
Message-ID: <285660.rc1475384373@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475369022@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475369022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475384373
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14780,6 +14780,8 @@ with pkgs;
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xppen = callPackage ../tools/misc/xppen { };

I read about it but couldn't quite comprehend why it is good outside of not having to add entries into the `top-level` thingy. Is it a new 24.05 thing? Have not been following the development that closely unfortunately. Can I ask what are the benefits and why is that so important?
