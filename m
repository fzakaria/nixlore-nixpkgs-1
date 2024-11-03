From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add sublist3r package for subdomain enumeration
Date: Sun, 03 Nov 2024 21:00:50 +0000
Message-ID: <353380.rc1827065496@nixpkgs.nixlore.dev>
In-Reply-To: <353380.patch.bae08ab0376c@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev> <353380.patch.bae08ab0376c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380#discussion_r1827065496
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -248,14 +248,16 @@ with pkgs;
> [...]
>  
>    alterx = callPackage ../tools/security/alterx { };
>  
>    altserver-linux = callPackage ../tools/misc/altserver-linux { };
>  
>    archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };
> + 
> +  sublist3r = callPackage ./../by-name/su/sublist3r/package.nix { /* ... */ };

Should not be needed.
