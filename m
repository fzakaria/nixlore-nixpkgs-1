From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.vapour: fix build
Date: Wed, 06 Mar 2024 19:44:05 +0000
Message-ID: <292892.rc1515068717@nixpkgs.nixlore.dev>
In-Reply-To: <292892.rc1513501921@nixpkgs.nixlore.dev>
References: <292892@nixpkgs.nixlore.dev> <292892.rc1513501921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292892#discussion_r1515068717
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -513,6 +513,7 @@ let
>      textshaping = [ pkgs.pkg-config ];
>      ragg = [ pkgs.pkg-config ];
>      qqconf = [ pkgs.pkg-config ];
> +    vapour = with pkgs; [ pkg-config proj gdal ];

Done, many thanks!
