From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Sun, 27 Oct 2024 22:57:33 +0000
Message-ID: <330190.rc1818201432@nixpkgs.nixlore.dev>
In-Reply-To: <330190.rc1817402370@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev> <330190.rc1817402370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#discussion_r1818201432
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -210,6 +215,14 @@ stdenv.mkDerivation (finalAttrs: {
>        mechanical engineering and architecture. Whether you are a hobbyist, a
>        programmer, an experienced CAD user, a student or a teacher, you will feel
>        right at home with FreeCAD.
> +

> so that it appears in search.nixos.org

It looks like a deviation of purpose of `longDescription`.

This field describes the software, not the input parameters of the build script.
Further, it is not "a field to be shown in search.nixos.org engine".

Further, the [discoverability of Nixpkgs is very problematic](https://github.com/NixOS/nixpkgs/issues/222431), and such workaround is far from helpful.
