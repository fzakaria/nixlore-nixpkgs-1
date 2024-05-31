From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 08:58:23 +0000
Message-ID: <270372.rc1622008464@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622008464
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +, libX11
> +, nexus-mods-app
> +, runCommand
> +, enableUnfree ? false # Set to true to support RAR format mods
> +}:
> +let
> +  pname = "nexus-mods-app";
> +  version = "0.4.1";

Bump to 0.5?
