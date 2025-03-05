From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Allow overriding privateTmp
Date: Wed, 05 Mar 2025 11:12:32 +0000
Message-ID: <387186.rc1981189832@nixpkgs.nixlore.dev>
In-Reply-To: <387186.patch.9858b625f354@nixpkgs.nixlore.dev>
References: <387186@nixpkgs.nixlore.dev> <387186.patch.9858b625f354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387186#discussion_r1981189832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -105,7 +106,7 @@ let
>        ${extraProfile}
>      '';
>  
> -    privateTmp = true;
> +    privateTmp = privateTmp;

We can use inherit here
