From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Wed, 06 Mar 2024 15:17:27 +0000
Message-ID: <291451.rc1514668378@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511298923@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511298923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1514668378
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, appimageTools

I'm still unsure where you're using `stdenv`, but `pkgs` is already imported within the nixpkgs repo. If you're making a derivation outside of the folder, you would have to use `pkgs`, but within the repo you don't have to.[Look here for more info](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) - I don't understand a lot of it myself.
