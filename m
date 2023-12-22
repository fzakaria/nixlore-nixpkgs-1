From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:23:31 +0000
Message-ID: <276112.rc1435352119@nixpkgs.nixlore.dev>
In-Reply-To: <276112.patch.7f6b89769ebe@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.patch.7f6b89769ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435352119
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation {
>  
>    nativeBuildInputs = [ gtk3 ];
>  
> -  propagatedBuildInputs = [ breeze-icons gnome-icon-theme hicolor-icon-theme ];
> +  propagatedBuildInputs = [ plasma5Packages.breeze-icons gnome-icon-theme hicolor-icon-theme ];

Are these changes necessary? They seem to bringing more than just the icons into scope for an icon package.
