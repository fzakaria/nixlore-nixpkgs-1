From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-04-15 -> 1.0.0-alpha.1
Date: Tue, 06 Aug 2024 14:20:34 +0000
Message-ID: <329686.rc1705630479@nixpkgs.nixlore.dev>
In-Reply-To: <329686.patch.bd8b8f2da6cd@nixpkgs.nixlore.dev>
References: <329686@nixpkgs.nixlore.dev> <329686.patch.bd8b8f2da6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329686#discussion_r1705630479
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -21,12 +21,11 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-edit";
> -  version = "unstable-2024-03-30";
> -

What happened to this line?  We usually leave a blank one between `version` and `src`, like there was before.
