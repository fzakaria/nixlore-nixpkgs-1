From: "jukremer" <jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-go-template: fix package declaration
Date: Fri, 26 Jul 2024 09:32:59 +0000
Message-ID: <328886.rc1692778272@nixpkgs.nixlore.dev>
In-Reply-To: <328886.rc1692688660@nixpkgs.nixlore.dev>
References: <328886@nixpkgs.nixlore.dev> <328886.rc1692688660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328886#discussion_r1692778272
X-GitHub-Login: jukremer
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

I thought it was redundant.
