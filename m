From: "filipdutescu" <filipdutescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.38.2 -> 0.39.0
Date: Tue, 07 Nov 2023 11:48:03 +0000
Message-ID: <266029.rc1384795041@nixpkgs.nixlore.dev>
In-Reply-To: <266029.patch.a5fb471c577e@nixpkgs.nixlore.dev>
References: <266029@nixpkgs.nixlore.dev> <266029.patch.a5fb471c577e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266029#discussion_r1384795041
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

hey, hope you don't mind the comment, was checking if anyone made an upgrade PR and saw yours and was a bit confused and curious as to why Perl was added as a dependency? could not find anything about it in the Zellij repo and hoped you might help me understand how you can figure such things out!

thanks for taking the time to upgrade the package, really looking forward to enjoying the update!
