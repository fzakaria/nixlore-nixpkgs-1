From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add railsy at 0.1.1
Date: Fri, 15 Nov 2024 15:02:27 +0000
Message-ID: <356107.rc1843961464@nixpkgs.nixlore.dev>
In-Reply-To: <356107.rc1843403319@nixpkgs.nixlore.dev>
References: <356107@nixpkgs.nixlore.dev> <356107.rc1843403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356107#discussion_r1843961464
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5148,6 +5148,8 @@ with pkgs;
>  
>    rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
>  
> +  railsy = callPackage ../by-name/ra/railsy { };

@steeleduncan You are right. Please remove this line.
