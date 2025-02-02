From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Sun, 02 Feb 2025 20:41:53 +0000
Message-ID: <373891.rc1938575661@nixpkgs.nixlore.dev>
In-Reply-To: <373891.rc1938568585@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.rc1938568585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1938575661
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -265,7 +246,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/flatpak/flatpak/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.lgpl21Plus;
>      maintainers = with lib.maintainers; [ getchoo ];
> -    mainProgram = "flatpak";

Oops, didn't meant to
