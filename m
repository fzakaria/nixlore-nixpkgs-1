From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oboete: 0.1.9 -> 0.1.10
Date: Mon, 07 Jul 2025 10:10:09 +0000
Message-ID: <423157.rc2189583827@nixpkgs.nixlore.dev>
In-Reply-To: <423157.patch.4eaf368512e5@nixpkgs.nixlore.dev>
References: <423157@nixpkgs.nixlore.dev> <423157.patch.4eaf368512e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423157#discussion_r2189583827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
> @@ -9,17 +9,17 @@
>  
>  rustPlatform.buildRustPackage rec {

We could perhaps get rid of `rec`?
