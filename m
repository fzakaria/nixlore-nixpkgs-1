From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texstudio: move to by-name and update
Date: Sun, 23 Feb 2025 02:11:33 +0000
Message-ID: <383984.rc1966650593@nixpkgs.nixlore.dev>
In-Reply-To: <383984.rc1966065793@nixpkgs.nixlore.dev>
References: <383984@nixpkgs.nixlore.dev> <383984.rc1966065793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383984#discussion_r1966650593
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5095,7 +5095,7 @@ with pkgs;
>  
>    texmaker = qt6Packages.callPackage ../applications/editors/texmaker { };
>  
> -  texstudio = qt6Packages.callPackage ../applications/editors/texstudio { };
> +  texstudio = qt6Packages.callPackage ../by-name/te/texstudio/package.nix { };

Ah, sorry I didn't spot qt6Packages.callPackage, if it's easier you can revert to previous version
