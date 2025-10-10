From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 09:09:35 +0000
Message-ID: <421125.rc2419021489@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2416994446@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2416994446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2419021489
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -409,6 +424,12 @@ lib.extendMkDerivation {
>        meta = {
>          # Add default meta information.
>          platforms = go.meta.platforms or lib.platforms.all;
> +        identifiers = {

done
