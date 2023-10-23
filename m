From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-mpris: init at unstable-2022-01-27
Date: Mon, 23 Oct 2023 00:03:28 +0000
Message-ID: <262673.rc1367995627@nixpkgs.nixlore.dev>
In-Reply-To: <262673@nixpkgs.nixlore.dev>
References: <262673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262673#discussion_r1367995627
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32709,6 +32709,8 @@ with pkgs;
>      wlroots = wlroots_0_15;
>    };
>  
> +  waybar-mpris = callPackage ../applications/misc/waybar/modules/waybar-mpris { };

Please move the package to `pkgs/by-name/wa/waybar-mpris/package.nix` and remove this line, thanks.
