From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove some unnecessary parens
Date: Fri, 26 Apr 2024 12:05:57 +0000
Message-ID: <306957.rc1580934064@nixpkgs.nixlore.dev>
In-Reply-To: <306957.patch.33c721b293be@nixpkgs.nixlore.dev>
References: <306957@nixpkgs.nixlore.dev> <306957.patch.33c721b293be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306957#discussion_r1580934064
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8056,7 +8056,7 @@ with pkgs;
>    fingerprintx = callPackage ../tools/security/fingerprintx { };
>  
>    bsd-finger = callPackage ../tools/networking/bsd-finger { };
> -  bsd-fingerd = bsd-finger.override({ buildClient = false; });
> +  bsd-fingerd = bsd-finger.override{ buildClient = false; };

Space here?
