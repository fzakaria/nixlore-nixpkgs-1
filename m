From: "ufUNnxagpM" <ufUNnxagpM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] majima: init at 0.4.0
Date: Fri, 01 Dec 2023 05:59:08 +0000
Message-ID: <269405.rc1411646815@nixpkgs.nixlore.dev>
In-Reply-To: <269405.rc1411214991@nixpkgs.nixlore.dev>
References: <269405@nixpkgs.nixlore.dev> <269405.rc1411214991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269405#discussion_r1411646815
X-GitHub-Login: ufUNnxagpM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5315,6 +5315,8 @@ with pkgs;
>  
>    maigret = callPackage ../tools/security/maigret { };
>  
> +  majima = callPackage ../tools/security/majima { };

Fixed in the latest push
