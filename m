From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 16:19:56 +0000
Message-ID: <312468.rc1605262356@nixpkgs.nixlore.dev>
In-Reply-To: <312468.rc1605250349@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev> <312468.rc1605250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468#discussion_r1605262356
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "~kennylevinsen";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-w68iKabVVIHB+ujCd5q+L4T6+Tfqedou3wXOuMGi6aw=";
> +    sha256 = "sha256-QFxE5c4XDOBa3rKpUFur6xOG+5m0NSCOWo7960ZWEow=";
>    };
>  
>    cargoHash = "sha256-vn1ih4YXsltR1zdy7BzS3CSJO9Uewx/654lRTSkWV0k=";

I can set cargoHash to empty in a new github pull request, but I'm wondering where in the build process on github do you get that error message for the new hash?
