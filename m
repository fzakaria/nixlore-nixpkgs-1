From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-go-template: fix package declaration
Date: Fri, 26 Jul 2024 08:19:28 +0000
Message-ID: <328886.rc1692688660@nixpkgs.nixlore.dev>
In-Reply-To: <328886.patch.1a5b97dc8280@nixpkgs.nixlore.dev>
References: <328886@nixpkgs.nixlore.dev> <328886.patch.1a5b97dc8280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328886#discussion_r1692688660
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
> @@ -17,11 +17,8 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
>  
> -  dontNpmBuild = true;
> -
>    meta = {
>      description = "Fixes prettier formatting for go templates";
> -    mainProgram = "prettier-plugin-go-template";

Is this not correct?
