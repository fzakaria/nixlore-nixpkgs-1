From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Thu, 04 Jul 2024 13:04:13 +0000
Message-ID: <324361.rc1665685584@nixpkgs.nixlore.dev>
In-Reply-To: <324361.rc1664476592@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev> <324361.rc1664476592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#discussion_r1665685584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-remote-desktop/default.nix
> @@ -73,7 +85,6 @@ stdenv.mkDerivation rec {
>      "-Dsystemd_system_unit_dir=${placeholder "out"}/lib/systemd/system"
>      "-Dsystemd_sysusers_dir=${placeholder "out"}/lib/sysusers.d"
>      "-Dsystemd_tmpfiles_dir=${placeholder "out"}/lib/tmpfiles.d"
> -    "-Dtests=false" # Too deep of a rabbit hole.

Not sure what you have seen – no tests will run unless `doCheck` is `true`.
