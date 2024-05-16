From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Thu, 16 May 2024 19:48:21 +0000
Message-ID: <311724.rc1603952337@nixpkgs.nixlore.dev>
In-Reply-To: <311724.patch.d4d4513dfb75@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.patch.d4d4513dfb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1603952337
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -39,7 +39,7 @@ assert stdenv.isDarwin -> !x11Support;
>  assert stdenv.isDarwin -> !waylandSupport;
>  rustPlatform.buildRustPackage rec {
>    pname = "espanso";
> -  version = "2.2.2-pre";
> +  version = "2.2-unstable-2024-05-14";

I think this line should go into the previous commit, the rest of the changes into the next one.
