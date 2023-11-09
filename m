From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobilecoin-wallet: 1.5.0 -> 1.8.0
Date: Thu, 09 Nov 2023 20:16:11 +0000
Message-ID: <266508.rc1388537897@nixpkgs.nixlore.dev>
In-Reply-To: <266508.rc1388399699@nixpkgs.nixlore.dev>
References: <266508@nixpkgs.nixlore.dev> <266508.rc1388399699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266508#discussion_r1388537897
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -576,6 +576,7 @@ mapAliases ({
>    miopen-opencl = throw "'miopen-opencl' has been replaced with 'rocmPackages.miopen-opencl'"; # Added 2023-10-08
>    mime-types = mailcap; # Added 2022-01-21
>    minizip2 = pkgs.minizip-ng; # Added 2022-12-28
> +  mobilecoin-wallet = throw "mobilecoin-wallet was removed from nixpkgs, because the repository does not exist anymore"; # Added 2023-11-09

Changed the purpose of the PR to a version update
