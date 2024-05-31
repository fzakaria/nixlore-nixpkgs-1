From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 09:05:18 +0000
Message-ID: <270372.rc1622019243@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1622008464@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1622008464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622019243
X-GitHub-Login: l0b0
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

As soon as I get the update script to work. I'm sick of fiddling to get deps.nix updated with every version.
