From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comical: fix build
Date: Tue, 31 Dec 2024 10:06:38 +0000
Message-ID: <369606.rc1900028701@nixpkgs.nixlore.dev>
In-Reply-To: <369606.rc1900023856@nixpkgs.nixlore.dev>
References: <369606@nixpkgs.nixlore.dev> <369606.rc1900023856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369606#discussion_r1900028701
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13339,10 +13339,6 @@ with pkgs;
>    cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
>    cudatext = cudatext-qt;
>  
> -  comical = callPackage ../applications/graphics/comical {

`comical` is still in `pkgs`, it just doesn't need an explicit `callPackage` if the expression is in `pkgs/by-name`. Or have I missed something?
