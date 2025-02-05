From: "naelstrof" <naelstrof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Wed, 05 Feb 2025 06:58:53 +0000
Message-ID: <379452.rc1942337767@nixpkgs.nixlore.dev>
In-Reply-To: <379452.rc1942322477@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.rc1942322477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1942337767
X-GitHub-Login: naelstrof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -267,6 +267,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  butler = callPackage ../by-name/bu/butler/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa;
> +  };
> +

I'm not sure how butler gets defined though, how is it intended to be added?
