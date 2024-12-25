From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Wed, 25 Dec 2024 15:17:37 +0000
Message-ID: <368138.rc1897401837@nixpkgs.nixlore.dev>
In-Reply-To: <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev> <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#discussion_r1897401837
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16906,6 +16906,8 @@ with pkgs;
>      buildShareware = true;
>    };
>  
> +  rquickshare-legacy = callPackage ../by-name/rq/rquickshare/package.nix { app-type = "legacy"; };

I am unsure how to prevent r-ryanthm from trying to update `rquickshare-legacy` instead of `rquickshare`.
