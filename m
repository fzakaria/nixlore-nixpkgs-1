From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.2.16
Date: Tue, 25 Feb 2025 14:35:35 +0000
Message-ID: <378952.rc1969910782@nixpkgs.nixlore.dev>
In-Reply-To: <378952.patch.8761e7bf1e32@nixpkgs.nixlore.dev>
References: <378952@nixpkgs.nixlore.dev> <378952.patch.8761e7bf1e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378952#discussion_r1969910782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
> @@ -0,0 +1,173 @@
> +{
> +  fetchurl,
> +  lib,
> +  stdenv,

`lib` and `stdenv` should be at the very top.
