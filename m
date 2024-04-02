From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Tue, 02 Apr 2024 15:10:39 +0000
Message-ID: <299579.c2032319265@nixpkgs.nixlore.dev>
In-Reply-To: <299579@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#issuecomment-2032319265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be the last published tag preceding the commit to keep the version monotonically increasing.

On Tue, 2 Apr 2024, 16:37 Jo-Blade, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/pa/papers/package.nix
> <https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548021313>:
>
> > +, dbus
> +, gst_all_1
> +, gi-docgen
> +, supportMultimedia ? true # PDF multimedia
> +, libgxps
> +, supportXPS ? true # Open XML Paper Specification via libgxps
> +, withLibsecret ? true
> +, libadwaita
> +, exempi
> +, cargo
> +, rustPlatform
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "papers";
> +  version = "unstable-2024-3-27";
>
> Why 45 rather than 46 ?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548021313>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY5DPFOHIE4RYI3BOYLY3K7DRAVCNFSM6AAAAABFLS2FQ2VHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTSNZUGAZTOMRUGI>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
