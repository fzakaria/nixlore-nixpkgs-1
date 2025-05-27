From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papertrail: switch to pname
Date: Tue, 27 May 2025 16:57:27 +0000
Message-ID: <411456.rc2109709480@nixpkgs.nixlore.dev>
In-Reply-To: <411456.patch.f3793de1d596@nixpkgs.nixlore.dev>
References: <411456@nixpkgs.nixlore.dev> <411456.patch.f3793de1d596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411456#discussion_r2109709480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papertrail/package.nix b/pkgs/by-name/pa/papertrail/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation {
>      ln -s ${papertrail-env}/bin/papertrail $out/bin/papertrail
>    '';
>  
> -  passthru.updateScript = bundlerUpdateScript "papertrail";
> +  passthru.updateScript = bundlerUpdateScript pname;

:-1: https://github.com/NixOS/nixpkgs/issues/277994
