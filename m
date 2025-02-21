From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texstudio: move to by-name and update
Date: Fri, 21 Feb 2025 19:33:43 +0000
Message-ID: <383984.rc1966065793@nixpkgs.nixlore.dev>
In-Reply-To: <383984.patch.a5057d655d2d@nixpkgs.nixlore.dev>
References: <383984@nixpkgs.nixlore.dev> <383984.patch.a5057d655d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383984#discussion_r1966065793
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

this line can be removed all by-name packages get included automatically
