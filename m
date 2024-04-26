From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 26 Apr 2024 13:20:55 +0000
Message-ID: <303573.rc1581030169@nixpkgs.nixlore.dev>
In-Reply-To: <303573.patch.6d162152e16f@nixpkgs.nixlore.dev>
References: <303573@nixpkgs.nixlore.dev> <303573.patch.6d162152e16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303573#discussion_r1581030169
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
> @@ -1,18 +1,20 @@
> [...]
> -    exec = "netbeans";
> -    comment = "Integrated Development Environment";
> -    desktopName = "Apache NetBeans IDE";
> -    genericName = "Integrated Development Environment";
> -    categories = [ "Development" ];
> -    icon = "netbeans";
> -  };
> +  desktopItems = [

not in derivation
