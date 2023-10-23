From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-mpris: init at unstable-2022-01-27
Date: Mon, 23 Oct 2023 00:14:48 +0000
Message-ID: <262673.rc1367997996@nixpkgs.nixlore.dev>
In-Reply-To: <262673.rc1367995627@nixpkgs.nixlore.dev>
References: <262673@nixpkgs.nixlore.dev> <262673.rc1367995627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262673#discussion_r1367997996
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32709,6 +32709,8 @@ with pkgs;
>      wlroots = wlroots_0_15;
>    };
>  
> +  waybar-mpris = callPackage ../applications/misc/waybar/modules/waybar-mpris { };

Sorry, didn't know about that other directory structure, I've always used top-level. I'll update it.
