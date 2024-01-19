From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 5.6.2 -> 5.8.4
Date: Fri, 19 Jan 2024 18:58:26 +0000
Message-ID: <281450.rc1459565890@nixpkgs.nixlore.dev>
In-Reply-To: <281450.rc1459532168@nixpkgs.nixlore.dev>
References: <281450@nixpkgs.nixlore.dev> <281450.rc1459532168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281450#discussion_r1459565890
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34372,9 +34372,9 @@ with pkgs;
>  
>    openbrf = libsForQt5.callPackage ../applications/misc/openbrf { };
>  
> -  opencpn = darwin.apple_sdk_11_0.callPackage ../applications/misc/opencpn {

I built `opencpn` on both an Intel Mac and an M1 Mac. It appears to work; the app is up, maps are displayed, and I'm able to plot a course. 🤷🏻‍♂️
