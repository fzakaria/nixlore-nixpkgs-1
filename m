From: "filipdutescu" <filipdutescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.38.2 -> 0.39.0
Date: Tue, 07 Nov 2023 13:20:51 +0000
Message-ID: <266029.rc1384903447@nixpkgs.nixlore.dev>
In-Reply-To: <266029.rc1384795041@nixpkgs.nixlore.dev>
References: <266029@nixpkgs.nixlore.dev> <266029.rc1384795041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266029#discussion_r1384903447
X-GitHub-Login: filipdutescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -3,6 +3,7 @@
>  , rustPlatform
>  , stdenv
>  , installShellFiles
> +, perl

Ah I see, nice catch! Thanks for explaining!
