From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Fri, 14 Feb 2025 09:51:48 +0000
Message-ID: <381881.rc1955862256@nixpkgs.nixlore.dev>
In-Reply-To: <381881.rc1955711854@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev> <381881.rc1955711854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#discussion_r1955862256
X-GitHub-Login: fgaz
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

> This has already been requested.

I see. Here it is for the record: https://gitlab.com/CalcProgrammer1/OpenRGB/-/issues/4609

> I don't know the reasons why it won't make any release.

They do say they are working on it. I trust they have good reasons not to release it yet.

> There is a real need to update on OpenRGB if you are a user of it you should know the situation around this project.

My point is that it depends on the user.

Personally I'm fine with a stable version because I don't have the very latest hardware and I'd like the program to work reliably. Other people will have opposite needs. We can't satisfy both at the same time, and Nix makes it easy for any one of the two groups to override the package anyway, so I think we should maintain the expected behaviour of a distro, which is to use a released version.
