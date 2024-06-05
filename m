From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castnow: make meta.hostname a proper URL
Date: Wed, 05 Jun 2024 09:46:07 +0000
Message-ID: <288411.rc1627386844@nixpkgs.nixlore.dev>
In-Reply-To: <288411.rc1491729158@nixpkgs.nixlore.dev>
References: <288411@nixpkgs.nixlore.dev> <288411.rc1491729158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288411#discussion_r1627386844
X-GitHub-Login: Aleksanaa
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

Writing a link directly to the homepage makes it easier to click and copy. (Anyway the link is already in `src.meta.homepage`. However, we do not recommend its use yet. We may automatically add this entry in `meta.repository` later.)
