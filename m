From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Wed, 30 Oct 2024 14:34:24 +0000
Message-ID: <330190.rc1822769685@nixpkgs.nixlore.dev>
In-Reply-To: <330190.rc1817402370@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev> <330190.rc1817402370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#discussion_r1822769685
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -210,6 +215,14 @@ stdenv.mkDerivation (finalAttrs: {
>        mechanical engineering and architecture. Whether you are a hobbyist, a
>        programmer, an experienced CAD user, a student or a teacher, you will feel
>        right at home with FreeCAD.
> +

I feel like we are mixing two orthogonal topics here : the issue you linked is about nixos options installing packages under the hood. Here I'm talking about package options that changes the derivation itself. These options are available for nix/nixpkgs itself, not only for nixos. Both are kinda related yes, but not entirely.

I agree `longDescription` was probably not meant for that, but in my opinion it's still better than nothing. I'd argue to keep this commit , but as you are set on removing this, I'll amend it and put this in a README.
