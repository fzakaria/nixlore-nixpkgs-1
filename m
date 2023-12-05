From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Tue, 05 Dec 2023 15:13:20 +0000
Message-ID: <271496.rc1415786271@nixpkgs.nixlore.dev>
In-Reply-To: <271496.rc1415270342@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.rc1415270342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1415786271
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20162,6 +20162,8 @@ with pkgs;
>  
>    surge-cli = callPackage ../development/tools/surge-cli { };
>  
> +  surrealist = callPackage ../development/tools/surrealist { };

Moved it :+1:
