From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add railsy at 0.1.1
Date: Fri, 15 Nov 2024 08:53:43 +0000
Message-ID: <356107.rc1843403319@nixpkgs.nixlore.dev>
In-Reply-To: <356107.patch.bd5cbefce445@nixpkgs.nixlore.dev>
References: <356107@nixpkgs.nixlore.dev> <356107.patch.bd5cbefce445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356107#discussion_r1843403319
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5148,6 +5148,8 @@ with pkgs;
>  
>    rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
>  
> +  railsy = callPackage ../by-name/ra/railsy { };

I could be wrong, but is this necessary with the package in `/by-name/`? I think you can remove this and it'd be fine
