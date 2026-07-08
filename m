From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sdwire: init
Date: Wed, 08 Jul 2026 09:33:08 +0000
Message-ID: <404689.rc3542822152@nixpkgs.nixlore.dev>
In-Reply-To: <404689.patch.0ab90ffa4bd6@nixpkgs.nixlore.dev>
References: <404689@nixpkgs.nixlore.dev> <404689.patch.0ab90ffa4bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404689#discussion_r3542822152
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15568,6 +15568,10 @@ self: super: with self; {
>  
>    sdnotify = callPackage ../development/python-modules/sdnotify { };
>  
> +  sdwire = sdwire-cli;
> +
> +  sdwire-cli = callPackage ../development/python-modules/sdwire-cli { };

I think the primary name should be the package name (`sdwire`)
