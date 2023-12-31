From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 31 Dec 2023 22:41:05 +0000
Message-ID: <277661.rc1438936340@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1438846987@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1438846987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1438936340
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3935,6 +3935,8 @@ with pkgs;
>  
>    hakrawler = callPackage ../tools/security/hakrawler { };
>  
> +  handheld-daemon = callPackage ../by-name/ha/handheld-daemon/package.nix { };

I wasn't sure which to choose, so I went with the more human-readable.

`services.handheldDaemon.enable` gives you a better idea of what you're doing than `services.hhd.enable`.
