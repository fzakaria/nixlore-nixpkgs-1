From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 14 Feb 2025 09:36:58 +0000
Message-ID: <381881.rc1955838586@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1955838586
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -14,13 +14,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openrgb";
> -  version = "0.9";
> +  version = "0.9-unstable-2025-02-13";

This has already been requested.
I don't know the reasons why it won't make any release.
And thanks for overrideAttrs it's kind of you.
But I have no problem applying its updates to my system.
There is a real need to update on OpenRGB if you are a user of it you should know the situation around this project.
