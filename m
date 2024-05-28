From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Tue, 28 May 2024 13:55:27 +0000
Message-ID: <314295.rc1617292872@nixpkgs.nixlore.dev>
In-Reply-To: <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev> <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#discussion_r1617292872
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -130,27 +130,27 @@ in stdenv.mkDerivation (finalAttrs: rec {
>      done
>  
>      substituteInPlace lib/Tools/env \
> -      --replace /usr/bin/env ${coreutils}/bin/env
> +      --replace-fail /usr/bin/env ${coreutils}/bin/env

Is this needed at all?  `/usr/bin/env` is guaranteed to exist.
