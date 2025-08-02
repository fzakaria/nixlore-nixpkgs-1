From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: init at 0.106.1
Date: Sat, 02 Aug 2025 21:44:18 +0000
Message-ID: <419914.rc2249411275@nixpkgs.nixlore.dev>
In-Reply-To: <419914.patch.78ced76b003a@nixpkgs.nixlore.dev>
References: <419914@nixpkgs.nixlore.dev> <419914.patch.78ced76b003a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419914#discussion_r2249411275
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -58,6 +58,7 @@ lib.makeScope newScope (
>          skim = callPackage ./skim.nix { };
>          semver = callPackage ./semver.nix { };
>          hcl = callPackage ./hcl.nix { };
> +        desktop_notifications = callPackage ./desktop-notifications.nix { };

this uses an underscore and the PR title uses a dash and the filename uses a dash. which is right?
