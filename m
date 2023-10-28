From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daktilo: init at 0.5.0
Date: Sat, 28 Oct 2023 13:23:48 +0000
Message-ID: <263962.rc1375254273@nixpkgs.nixlore.dev>
In-Reply-To: <263962.rc1375253812@nixpkgs.nixlore.dev>
References: <263962@nixpkgs.nixlore.dev> <263962.rc1375253812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263962#discussion_r1375254273
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/daktilo/default.nix b/pkgs/tools/misc/daktilo/default.nix
> @@ -0,0 +1,63 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, installShellFiles
> +, stdenv
> +, darwin
> +, unixtools
> +, pkgs

Ah, I missed the "with pkgs;" too - listen to @h7x4 instead, they're doing a better job at reviewing this than I am :P
