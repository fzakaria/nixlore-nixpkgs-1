From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Tue, 24 Oct 2023 05:33:23 +0000
Message-ID: <262387.rc1369647529@nixpkgs.nixlore.dev>
In-Reply-To: <262387@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1369647529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25389,6 +25389,8 @@ with pkgs;
>    stlink = callPackage ../development/tools/misc/stlink { };
>    stlink-gui = callPackage ../development/tools/misc/stlink { withGUI = true; };
>  
> +  stlink-tool = callPackage ../development/tools/misc/stlink-tool { };

Please move the package to `pkgs/by-name/st/stlink-tool/package.nix` and drop this line, thanks.
