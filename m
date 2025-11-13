From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphqurl: add updateScript and testVersion
Date: Thu, 13 Nov 2025 07:40:32 +0000
Message-ID: <336950.rc2522050907@nixpkgs.nixlore.dev>
In-Reply-To: <336950.rc1838154137@nixpkgs.nixlore.dev>
References: <336950@nixpkgs.nixlore.dev> <336950.rc1838154137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336950#discussion_r2522050907
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphqurl/package.nix b/pkgs/by-name/gr/graphqurl/package.nix
> @@ -18,6 +21,15 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };

Thanks! You are absolutely right (I swear I'm not an AI :sweat_smile: ). Fixed, after a year...
