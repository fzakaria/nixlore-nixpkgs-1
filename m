From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gping: 1.18.0 -> 1.19.0, move to pkgs/by-name
Date: Wed, 15 Jan 2025 07:48:21 +0000
Message-ID: <372259.rc1916076307@nixpkgs.nixlore.dev>
In-Reply-To: <372259.patch.41cf2b03a58a@nixpkgs.nixlore.dev>
References: <372259@nixpkgs.nixlore.dev> <372259.patch.41cf2b03a58a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372259#discussion_r1916076307
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -29,6 +29,12 @@ rustPlatform.buildRustPackage rec {
>      installManPage gping.1
>    '';
>  
> +  checkFlags = [

please add a comment as to why these are disabled
