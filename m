From: "hmanhng" <hmanhng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.2 -> 0.5.4
Date: Wed, 03 Jan 2024 03:35:09 +0000
Message-ID: <278352.rc1440041176@nixpkgs.nixlore.dev>
In-Reply-To: <278352.rc1440015619@nixpkgs.nixlore.dev>
References: <278352@nixpkgs.nixlore.dev> <278352.rc1440015619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278352#discussion_r1440041176
X-GitHub-Login: hmanhng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -24,8 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dmanpages=enabled"
>      "-Dconvert-icon=enabled"
>      "-Dsynctex=enabled"
> +    "-Dtests=disabled"

I don't know what the problem is with libseccomp when testing
 could be here [#324](https://git.pwmt.org/pwmt/zathura/-/issues/324)
