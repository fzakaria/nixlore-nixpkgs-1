From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carto: remove orphaned symlinks
Date: Sun, 04 May 2025 12:49:57 +0000
Message-ID: <404008.rc2072609908@nixpkgs.nixlore.dev>
In-Reply-To: <404008.rc2072598263@nixpkgs.nixlore.dev>
References: <404008@nixpkgs.nixlore.dev> <404008.rc2072598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404008#discussion_r2072609908
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carto/package.nix b/pkgs/by-name/ca/carto/package.nix
> @@ -19,6 +19,11 @@ buildNpmPackage rec {
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    # removing broken symlinks

yeah the changes make sense, thank you :)
