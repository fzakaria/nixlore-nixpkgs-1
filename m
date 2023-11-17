From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CHOWTapeModel: 2.10.0 -> 2.11.4
Date: Fri, 17 Nov 2023 10:42:28 +0000
Message-ID: <268076.rc1397074745@nixpkgs.nixlore.dev>
In-Reply-To: <268076.patch.c0495a8f3fab@nixpkgs.nixlore.dev>
References: <268076@nixpkgs.nixlore.dev> <268076.patch.c0495a8f3fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268076#discussion_r1397074745
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -41,36 +76,51 @@ stdenv.mkDerivation rec {
>      libsepol
>      libsysprof-capture
>      libthai
> +    libuuid
>      libxkbcommon
>      lv2
>      pcre
> +    pcre2

Do we need both pcre and pcre2?
