From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Sun, 15 Oct 2023 09:48:39 +0000
Message-ID: <261138.rc1359844481@nixpkgs.nixlore.dev>
In-Reply-To: <261138.rc1359709211@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.rc1359709211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1359844481
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -1,7 +1,7 @@
>  { callPackage, ... } @ args:
>  
>  callPackage ./generic.nix (args // {
> -  version = "5.1.5";
> +  version = "5.2.0";
>    kde-channel = "stable";
> -  sha256 = "1lx4x4affkbh47b7w5qvahkkr4db0vcw6h24nykak6gpy2z5wxqw";
> +  sha256 = "15wjia5509rqg2h6kh5a6cd90mdjr7ij4xfcp586ghsri9rijsnk";

done.
