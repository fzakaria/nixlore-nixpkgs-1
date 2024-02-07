From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Wed, 07 Feb 2024 14:42:09 +0000
Message-ID: <286284.rc1481581075@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479756063@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479756063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1481581075
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20309,6 +20309,8 @@ with pkgs;
>  
>    xcpretty = callPackage ../development/tools/xcpretty { };
>  
> +  xcbeautify = callPackage ../by-name/xc/xcbeautify/package.nix { stdenv = gcc13Stdenv; };
> +

so my question to both of you would be where should i place this package then?
This package is similar to `xcpreety` and hence I at first placed it there, but as the CI complained I moved it to `pkgs/by-name/xc/xcbeautify/package.nix`
some clarity on next steps would be great :)
