From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castnow: make meta.hostname a proper URL
Date: Fri, 03 May 2024 16:03:01 +0000
Message-ID: <288411.rc1589401412@nixpkgs.nixlore.dev>
In-Reply-To: <288411.rc1491729158@nixpkgs.nixlore.dev>
References: <288411@nixpkgs.nixlore.dev> <288411.rc1491729158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288411#discussion_r1589401412
X-GitHub-Login: j4m3s-s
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

Hi! Sorry for answering so late, it seems I've missed the notification.

What do you mean by strings literal in that context ? I'm not sure I see how `src` update could cause issues, if you could explain :).
