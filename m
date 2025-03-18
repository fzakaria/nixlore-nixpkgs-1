From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Tue, 18 Mar 2025 12:44:12 +0000
Message-ID: <383648.rc2000965753@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965531690@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965531690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r2000965753
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15543,7 +15543,7 @@ with pkgs;
>    };
>  
>    openvscode-server = callPackage ../servers/openvscode-server {
> -    nodejs = nodejs_18;
> +    nodejs = nodejs_22;

That's an ok stance to take, I guess
