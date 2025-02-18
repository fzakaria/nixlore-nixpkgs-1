From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiddler-everywhere: init at 6.1.0
Date: Tue, 18 Feb 2025 01:36:25 +0000
Message-ID: <382983.rc1958933169@nixpkgs.nixlore.dev>
In-Reply-To: <382983@nixpkgs.nixlore.dev>
References: <382983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382983#discussion_r1958933169
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiddler/package.nix b/pkgs/by-name/fi/fiddler/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  fetchurl,
> +  appimageTools,
> +}:
> +
> +appimageTools.wrapAppImage rec {
> +  pname = "fiddler-everywhere";

Not sure what the proper convention is, but I referenced the [`lbry` package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/lb/lbry/package.nix) which uses a similar convention.
