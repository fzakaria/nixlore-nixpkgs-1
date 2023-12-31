From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 08:39:52 +0000
Message-ID: <277661.rc1438846987@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1438846987
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3935,6 +3935,8 @@ with pkgs;
>  
>    hakrawler = callPackage ../tools/security/hakrawler { };
>  
> +  handheld-daemon = callPackage ../by-name/ha/handheld-daemon/package.nix { };

`hhd` or `handheld-daemon`? I'm sure hhd is available.
