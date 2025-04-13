From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.watchfiles: cleanup, update
Date: Sun, 13 Apr 2025 14:02:20 +0000
Message-ID: <398228.rc2041132087@nixpkgs.nixlore.dev>
In-Reply-To: <398228.patch.8fb3657465d0@nixpkgs.nixlore.dev>
References: <398228@nixpkgs.nixlore.dev> <398228.patch.8fb3657465d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398228#discussion_r2041132087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -80,7 +80,7 @@ let
>          hash = "sha256-ME/mkaHhFeHajTbc7zhg9vtf/8XgkgSRu9I/mlQXnds=";
>        };
>        postPatch = "";
> -      patches = [];
> +      patches = [ ];

I'm turning a blind eye on this commit, it clearly shouldn't be here.
