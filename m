From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: init at 0.106.1
Date: Sat, 02 Aug 2025 22:17:24 +0000
Message-ID: <419914.rc2249432926@nixpkgs.nixlore.dev>
In-Reply-To: <419914.rc2249411275@nixpkgs.nixlore.dev>
References: <419914@nixpkgs.nixlore.dev> <419914.rc2249411275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419914#discussion_r2249432926
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -58,6 +58,7 @@ lib.makeScope newScope (
>          skim = callPackage ./skim.nix { };
>          semver = callPackage ./semver.nix { };
>          hcl = callPackage ./hcl.nix { };
> +        desktop_notifications = callPackage ./desktop-notifications.nix { };

Changed PR title. @dtomvan do you know if nu plugins follow a convention for package and file name? Do you want me to use - or _ for both?
