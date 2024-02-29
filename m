From: "Sanskarzz" <Sanskarzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 09:15:40 +0000
Message-ID: <292144.rc1507253778@nixpkgs.nixlore.dev>
In-Reply-To: <292144.rc1507211140@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.rc1507211140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1507253778
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,37 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "kyverno-chainsaw";
> +  version = "0.1.6";

For kyverno nix package there is [bot](https://github.com/r-ryantm) who update version we will be used in this package also ?
