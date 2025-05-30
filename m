From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Fri, 30 May 2025 11:29:20 +0000
Message-ID: <405944.rc2115746873@nixpkgs.nixlore.dev>
In-Reply-To: <405944.rc2115421675@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev> <405944.rc2115421675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#discussion_r2115746873
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4760,6 +4760,8 @@ with pkgs;
>  
>    td = callPackage ../tools/misc/td { };
>  
> +  tde2e = callPackage ../by-name/td/tdlib/package.nix { tde2eOnly = true; };

Yeah to me it's fine either way. But I figured since they are basically seperate packages (`TD_E2E_ONLY`, as per its name, configures the build so that the rest of tdlib isn't compiled). I'll just remove the alias.
