From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] tracy: 0.10 -> 0.11.1 + other changes
Date: Fri, 24 Jan 2025 15:57:05 +0000
Message-ID: <376341.rc1928906184@nixpkgs.nixlore.dev>
In-Reply-To: <376341.patch.dda0966bea5a@nixpkgs.nixlore.dev>
References: <376341@nixpkgs.nixlore.dev> <376341.patch.dda0966bea5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376341#discussion_r1928906184
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3277,7 +3277,9 @@ with pkgs;
>  
>    tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
>  
> -  tracy-x11 = callPackage ../by-name/tr/tracy/package.nix { withWayland = false; };

Maybe not a good idea to remove the symbol in a stable branch?
