From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.7.0 -> 0.16.1
Date: Wed, 13 Dec 2023 10:45:36 +0000
Message-ID: <273865.rc1425174853@nixpkgs.nixlore.dev>
In-Reply-To: <273865.r1779350714@nixpkgs.nixlore.dev>
References: <273865@nixpkgs.nixlore.dev> <273865.r1779350714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273865#discussion_r1425174853
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3915,6 +3915,8 @@ with pkgs;
>  
>    go2rtc = callPackage ../tools/video/go2rtc { };
>  
> +  godeadcode = callPackage ../development/tools/godeadcode { };

Use pkgs/by-name
