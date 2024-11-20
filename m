From: "keller00" <keller00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aactivator: init at 2.0.0
Date: Wed, 20 Nov 2024 17:16:19 +0000
Message-ID: <357493.rc1850710464@nixpkgs.nixlore.dev>
In-Reply-To: <357493@nixpkgs.nixlore.dev>
References: <357493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357493#discussion_r1850710464
X-GitHub-Login: keller00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -215,6 +215,8 @@ with pkgs;
>  
>    # addDriverRunpath is the preferred package name, as this enables
>    # many more scenarios than just opengl now.
> +  aactivator = python3Packages.callPackage ../development/python-modules/aactivator { };
> +

I assume that you didn't want me to remove this, but update it once I moved the definition into `pkgs/by-name`
