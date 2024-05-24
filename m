From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] everforest-gtk-theme: init at 0-unstable-2023-03-20
Date: Fri, 24 May 2024 08:32:25 +0000
Message-ID: <313761.rc1613089414@nixpkgs.nixlore.dev>
In-Reply-To: <313761.patch.cf27cbd0de4c@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev> <313761.patch.cf27cbd0de4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761#discussion_r1613089414
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Everforest-GTK-Theme";
> +  version = "1.0";

Where is that 1.0??? This should be `0-unstable-2024-xx-yy` with a commit date.
