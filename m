From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-monitor-config: init at 0-unstable-2023-09-26
Date: Thu, 23 May 2024 15:07:01 +0000
Message-ID: <313993.rc1611872212@nixpkgs.nixlore.dev>
In-Reply-To: <313993@nixpkgs.nixlore.dev>
References: <313993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313993#discussion_r1611872212
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -236,6 +236,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-flashback = callPackage ./misc/gnome-flashback { };
>  
> +  gnome-monitor-config = callPackage ./misc/gnome-monitor-config { };

New packages should go to `by-name`.
