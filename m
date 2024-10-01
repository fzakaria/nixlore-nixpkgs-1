From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/by-name: rewrite hashes in SRI format
Date: Tue, 01 Oct 2024 11:52:09 +0000
Message-ID: <341924.rc1782631867@nixpkgs.nixlore.dev>
In-Reply-To: <341924.patch.4538b56ab54a@nixpkgs.nixlore.dev>
References: <341924@nixpkgs.nixlore.dev> <341924.patch.4538b56ab54a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341924#discussion_r1782631867
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -9,7 +9,7 @@
>  
>  let
>    version = "2.3.0";
> -  sha256 = "sha256-ZQs1rWI31qDo/BgjrmiNnEdR2OL8bUHVz+j5VceEp2k=";
> +  hash = "sha256-ZQs1rWI31qDo/BgjrmiNnEdR2OL8bUHVz+j5VceEp2k=";

This change change broke `fluxcd` update script logic. And it was already using SRI. Fix at: #345690
