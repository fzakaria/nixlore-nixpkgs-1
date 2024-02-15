From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castnow: make meta.hostname a proper URL
Date: Thu, 15 Feb 2024 22:11:58 +0000
Message-ID: <288411.rc1491729158@nixpkgs.nixlore.dev>
In-Reply-To: <288411.patch.31d0fedb4066@nixpkgs.nixlore.dev>
References: <288411@nixpkgs.nixlore.dev> <288411.patch.31d0fedb4066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288411#discussion_r1491729158
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/castnow/default.nix b/pkgs/tools/networking/castnow/default.nix
> @@ -20,7 +20,7 @@ buildNpmPackage rec {
>  
>    meta = {
>      description = "Command-line Chromecast player";
> -    homepage = "commandline chromecast player";
> +    homepage = "https://github.com/${src.owner}/${src.repo}";

I would use a string literal here, just in case of `src` updates.
