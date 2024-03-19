From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 19 Mar 2024 16:07:38 +0000
Message-ID: <294314.rc1530683854@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.7f1971f9fb71@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.7f1971f9fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1530683854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4644,7 +4644,7 @@ with pkgs;
>  
>    clevercsv = with python3Packages; toPythonApplication clevercsv;
>  
> -  clevis = callPackage ../tools/security/clevis {
> +  clevis = callPackage ../by-name/cl/clevis/package.nix {
>      asciidoc = asciidoc-full;
>    };

We can probably inline this
