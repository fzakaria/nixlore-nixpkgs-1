From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texstudio: move to by-name and update
Date: Sat, 22 Feb 2025 22:55:00 +0000
Message-ID: <383984.rc1966619171@nixpkgs.nixlore.dev>
In-Reply-To: <383984.rc1966065793@nixpkgs.nixlore.dev>
References: <383984@nixpkgs.nixlore.dev> <383984.rc1966065793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383984#discussion_r1966619171
X-GitHub-Login: ajs124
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

Even though the package is using `qt6Packages.callPackage`?
