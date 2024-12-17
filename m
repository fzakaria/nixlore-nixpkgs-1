From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgroll: 0.7.0 -> 0.8.0
Date: Tue, 17 Dec 2024 00:25:55 +0000
Message-ID: <365668.rc1887739685@nixpkgs.nixlore.dev>
In-Reply-To: <365668.patch.d9c41db7e554@nixpkgs.nixlore.dev>
References: <365668@nixpkgs.nixlore.dev> <365668.patch.d9c41db7e554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365668#discussion_r1887739685
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
> @@ -9,19 +9,20 @@
>    rustPlatform,
>    stdenv,
>  }:
> -
>  rustPlatform.buildRustPackage rec {
>    pname = "squawk";

Is _squawk_ a dependency of _pgroll_? I don't see it being referenced.
