From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wazuh-agent: init at 4.7.3
Date: Sat, 04 May 2024 15:22:57 +0000
Message-ID: <308041.rc1590005644@nixpkgs.nixlore.dev>
In-Reply-To: <308041.r2039377670@nixpkgs.nixlore.dev>
References: <308041@nixpkgs.nixlore.dev> <308041.r2039377670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308041#discussion_r1590005644
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7716,6 +7716,8 @@ with pkgs;
>  
>    wayback = callPackage ../tools/misc/wayback { };
>  
> +  wazuh = callPackage ../tools/security/wazuh { };

Please add you package in `pkgs/by-name`
