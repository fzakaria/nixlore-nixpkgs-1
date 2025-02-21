From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 21 Feb 2025 14:07:38 +0000
Message-ID: <383648.rc1965531690@nixpkgs.nixlore.dev>
In-Reply-To: <383648.patch.fd8e6aa6478a@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.patch.fd8e6aa6478a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1965531690
X-GitHub-Login: doronbehar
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

Why pin this? Isn't `nodejs_22 == nodejs`?
