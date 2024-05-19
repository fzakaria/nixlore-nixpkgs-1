From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] racket: 8.12 -> 8.13
Date: Sun, 19 May 2024 08:48:59 +0000
Message-ID: <312773.rc1605980792@nixpkgs.nixlore.dev>
In-Reply-To: <312773.rc1605977567@nixpkgs.nixlore.dev>
References: <312773@nixpkgs.nixlore.dev> <312773.rc1605977567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312773#discussion_r1605980792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -50,7 +50,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "racket";
> -  version = "8.12"; # always change at once with ./minimal.nix
> +  version = "8.13"; # always change at once with ./minimal.nix

I got it and made some changes, let me know if it's OK.
