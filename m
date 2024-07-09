From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdelta: change meta.homepage
Date: Tue, 09 Jul 2024 17:22:27 +0000
Message-ID: <325491.rc1670911342@nixpkgs.nixlore.dev>
In-Reply-To: <325491.patch.53136d94b6c3@nixpkgs.nixlore.dev>
References: <325491@nixpkgs.nixlore.dev> <325491.patch.53136d94b6c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325491#discussion_r1670911342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xdelta/default.nix b/pkgs/tools/compression/xdelta/default.nix
> @@ -54,7 +54,6 @@ in stdenv.mkDerivation rec {
>        file differences. This is similar to diff and patch, but it is targeted
>        for binary files and does not generate human readable output.
>      '';
> -    homepage = "http://xdelta.org/";

Just point to GitHub?
