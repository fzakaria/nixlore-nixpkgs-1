From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Fri, 14 Mar 2025 11:30:00 +0000
Message-ID: <389259.rc1995385127@nixpkgs.nixlore.dev>
In-Reply-To: <389259.rc1993769676@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.rc1993769676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1995385127
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -16,18 +16,24 @@
> [...]
>  
> -  version = "1.5.0-beta.7";
> +  version = "1.5.0-beta.8";
>    # We have to hardcode revision because upstream often create multiple releases for the same version number.
> -  # This is the commit hash that maps to 1.5.0-beta.7 released on 2024-11-20
> -  rev = "45b5bc72f617c5aea306450d6592da66ade53568";
> +  # This is the commit hash that maps to 1.5.0-beta.8 released on 2025-03-12
> +  rev = "de11d84afac7873044568606a8468c78d57aceda";

Nope, I can move it outside of the derivation
