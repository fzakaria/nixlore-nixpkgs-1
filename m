From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:01:36 +0000
Message-ID: <414083.rc2127643660@nixpkgs.nixlore.dev>
In-Reply-To: <414083@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127643660
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "The universal database tool";
> +    description = "Universal database tool";

i think this changes the description semantically
