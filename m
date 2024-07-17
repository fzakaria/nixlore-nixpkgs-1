From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf: unbreak package
Date: Wed, 17 Jul 2024 11:19:52 +0000
Message-ID: <327641.rc1680879372@nixpkgs.nixlore.dev>
In-Reply-To: <327641.rc1679464910@nixpkgs.nixlore.dev>
References: <327641@nixpkgs.nixlore.dev> <327641.rc1679464910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327641#discussion_r1680879372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14433,6 +14433,7 @@ with pkgs;
>    wireguard-go = callPackage ../tools/networking/wireguard-go { };
>  
>    wkhtmltopdf-bin = callPackage ../tools/graphics/wkhtmltopdf-bin { };
> +  wkhtmltopdf = wkhtmltopdf-bin;

#327890
