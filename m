From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] move all packages from budgie & budgiePlugins scopes
Date: Sat, 13 Jul 2024 10:54:55 +0000
Message-ID: <326687.rc1676806282@nixpkgs.nixlore.dev>
In-Reply-To: <326687.patch.d419ba0b56bd@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev> <326687.patch.d419ba0b56bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687#discussion_r1676806282
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37171,9 +37171,6 @@ with pkgs;
>      appls = [ prio ];
>    };
>  
> -  budgie = recurseIntoAttrs (callPackage ../desktops/budgie { });
> -  budgiePlugins = recurseIntoAttrs (callPackage ../desktops/budgie/plugins { });
> -

Maybe we should add throw message in aliases.nix?
