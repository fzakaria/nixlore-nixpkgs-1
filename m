From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sat, 02 Dec 2023 13:42:55 +0000
Message-ID: <271658.rc1412801983@nixpkgs.nixlore.dev>
In-Reply-To: <271658.r1760874711@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.r1760874711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1412801983
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5993,6 +5991,8 @@ with pkgs;
>  
>    midicsv = callPackage ../tools/audio/midicsv { };
>  
> +  mihomo = callPackage ../tools/networking/mihomo { };

Sorry to bother, but is it possible to use the `pkgs/by-name`  layout here?
