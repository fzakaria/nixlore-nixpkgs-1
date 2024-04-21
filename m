From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Sun, 21 Apr 2024 11:45:39 +0000
Message-ID: <262387.rc1573724098@nixpkgs.nixlore.dev>
In-Reply-To: <262387.rc1369647529@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.rc1369647529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1573724098
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25389,6 +25389,8 @@ with pkgs;
>    stlink = callPackage ../development/tools/misc/stlink { };
>    stlink-gui = callPackage ../development/tools/misc/stlink { withGUI = true; };
>  
> +  stlink-tool = callPackage ../development/tools/misc/stlink-tool { };

Done
