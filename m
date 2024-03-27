From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefisettings: unstable-2024-02-20 -> 0-unstable-2024-03-26
Date: Wed, 27 Mar 2024 23:56:36 +0000
Message-ID: <299568.rc1542163100@nixpkgs.nixlore.dev>
In-Reply-To: <299568.rc1542161866@nixpkgs.nixlore.dev>
References: <299568@nixpkgs.nixlore.dev> <299568.rc1542161866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299568#discussion_r1542163100
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
> @@ -5,19 +5,24 @@
>  
>  rustPlatform.buildRustPackage {
>    name = "uefisettings";
> -  version = "unstable-2024-02-20";
> +  version = "unstable-0-2024-03-26";

sorry for rushing, will fix tomorrow
