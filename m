From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Mon, 24 Feb 2025 08:07:30 +0000
Message-ID: <383282.rc1967171693@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.d06f732760bc@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.d06f732760bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1967171693
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -71,6 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> +  passthru = {

This seems to be needed for `step-ca` to test to have `passthru.tests`? …but can’t hurt to have.
