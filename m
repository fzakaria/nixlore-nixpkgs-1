From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-way: pull source from github to be able to run unit tests
Date: Sun, 11 May 2025 12:33:42 +0000
Message-ID: <405637.rc2083512367@nixpkgs.nixlore.dev>
In-Reply-To: <405637.patch.3a055bba6991@nixpkgs.nixlore.dev>
References: <405637@nixpkgs.nixlore.dev> <405637.patch.3a055bba6991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405637#discussion_r2083512367
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-way/package.nix b/pkgs/by-name/th/the-way/package.nix
> @@ -19,8 +19,6 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  useNextest = true;
> -
>    postInstall = ''

Also, it would be good to make this conditional, see #308283
