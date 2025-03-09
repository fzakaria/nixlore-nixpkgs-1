From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: move to by-name
Date: Sun, 09 Mar 2025 19:48:46 +0000
Message-ID: <388484.rc1986405923@nixpkgs.nixlore.dev>
In-Reply-To: <388484.patch.ec4299919a78@nixpkgs.nixlore.dev>
References: <388484@nixpkgs.nixlore.dev> <388484.patch.ec4299919a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388484#discussion_r1986405923
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4678,7 +4678,7 @@ with pkgs;
>  
>    podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose { };
>  
> -  podman-desktop = callPackage ../applications/virtualization/podman-desktop {
> +  podman-desktop = callPackage ../by-name/po/podman-desktop/package.nix {
>      inherit (darwin) autoSignDarwinBinariesHook;
>      electron = electron_34;

can probably inline this
