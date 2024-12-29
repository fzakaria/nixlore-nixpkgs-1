From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 4.13.2 -> 4.14.0
Date: Sun, 29 Dec 2024 09:44:04 +0000
Message-ID: <368993.rc1899097578@nixpkgs.nixlore.dev>
In-Reply-To: <368993.patch.af5356b74c2e@nixpkgs.nixlore.dev>
References: <368993@nixpkgs.nixlore.dev> <368993.patch.af5356b74c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368993#discussion_r1899097578
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -28,16 +28,18 @@
> [...]
>      repo = "gzdoom";
>      rev = "g${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-3nkdpJ3XO58YHtjVTwxdSdCL6CnMcih6mTnI7FXLm34=";
> +    hash = "sha256-+gLWt1qBKl8xGK6sALnjqPuXcBexjWKbEkbRMFtLcbE=";
>    };
>  
> +  patches = [ ./string_format.patch ];

It would be nice if you could add a comment with what exactly this does and why it's needed.
