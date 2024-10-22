From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm: fix build
Date: Tue, 22 Oct 2024 13:16:38 +0000
Message-ID: <350450.rc1810710526@nixpkgs.nixlore.dev>
In-Reply-To: <350450.patch.6cf82f608c4a@nixpkgs.nixlore.dev>
References: <350450@nixpkgs.nixlore.dev> <350450.patch.6cf82f608c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350450#discussion_r1810710526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
> @@ -60,7 +63,7 @@ stdenv.mkDerivation {
>      sed -i "s|/usr/share/|$out/share/|" src/common/load_save.cpp

Those should be in postPatch and use susbtituteInPlace
