From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `noNakedPointer` option to the ocaml package
Date: Wed, 07 May 2025 06:16:14 +0000
Message-ID: <404668.rc2076867987@nixpkgs.nixlore.dev>
In-Reply-To: <404668.rc2076257453@nixpkgs.nixlore.dev>
References: <404668@nixpkgs.nixlore.dev> <404668.rc2076257453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404668#discussion_r2076867987
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -38,6 +39,7 @@ assert flambdaSupport -> lib.versionAtLeast version "4.03";
>  assert spaceTimeSupport -> lib.versionAtLeast version "4.04" && lib.versionOlder version "4.12";
>  assert unsafeStringSupport -> lib.versionAtLeast version "4.06" && lib.versionOlder version "5.0";
>  assert framePointerSupport -> lib.versionAtLeast version "4.01";
> +assert noNakedPointers -> lib.versionOlder version "5.0";

done :)
