From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigpemu: init at 1.17
Date: Sun, 22 Dec 2024 06:07:51 +0000
Message-ID: <366367.rc1894798928@nixpkgs.nixlore.dev>
In-Reply-To: <366367.rc1894796826@nixpkgs.nixlore.dev>
References: <366367@nixpkgs.nixlore.dev> <366367.rc1894796826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366367#discussion_r1894798928
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1440,6 +1440,9 @@ with pkgs;
>  
>    winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
>  
> +  bigpemu = callPackage ../by-name/bi/bigpemu/package.nix {
> +    buildFHSUserEnv = buildFHSEnv;
> +  };

Artifact of before I realized I needed to do the by-name. Updated.
