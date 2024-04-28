From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removing FRidh as active maintainer of packages
Date: Sun, 28 Apr 2024 22:21:12 +0000
Message-ID: <307431.rc1582421189@nixpkgs.nixlore.dev>
In-Reply-To: <307431.rc1582090061@nixpkgs.nixlore.dev>
References: <307431@nixpkgs.nixlore.dev> <307431.rc1582090061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307431#discussion_r1582421189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kile/default.nix b/pkgs/applications/editors/kile/default.nix
> @@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "User-friendly TeX/LaTeX authoring tool for the KDE desktop environment";
>      homepage = "https://www.kde.org/applications/office/kile/";
> -    maintainers = with lib.maintainers; [ fridh ];

@AndersonTorres I am not aware that we are checking this on nixpkgs level, likely some editor linter but I personally think it is fine to ignore that to explicitly document that the package have no maintainer.
