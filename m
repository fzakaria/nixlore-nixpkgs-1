From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.latest: 2.25 -> 2.26
Date: Tue, 11 Mar 2025 12:38:32 +0000
Message-ID: <388965.rc1989167399@nixpkgs.nixlore.dev>
In-Reply-To: <388965.patch.a09345e0e7f9@nixpkgs.nixlore.dev>
References: <388965@nixpkgs.nixlore.dev> <388965.patch.a09345e0e7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388965#discussion_r1989167399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nil/package.nix b/pkgs/by-name/ni/nil/package.nix
> @@ -20,9 +20,7 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-7TR/xTc66WpPszJDrpisVvHXl2+FGrUOskZAkGyY04Q=";
>  
> -  nativeBuildInputs = [
> -    (lib.getBin nixVersions.latest)

@oxalica please confirm we no longer need this with nix 2.24.
