From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Mon, 09 Jun 2025 09:00:04 +0000
Message-ID: <412905.rc2135334276@nixpkgs.nixlore.dev>
In-Reply-To: <412905.r2909418829@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev> <412905.r2909418829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#discussion_r2135334276
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-sugar-dark/default.nix b/pkgs/data/themes/sddm-sugar-dark/default.nix
> @@ -1,15 +1,16 @@
> [...]
>    pname = "sddm-sugar-dark";
>    version = "1.2";
>  
> -  src = pkgs.fetchFromGitHub {
> +  src = fetchFromGitHub {
>      owner = "MarianArlt";
>      repo = "sddm-sugar-dark";
>      rev = "v${version}";

`tag = `
