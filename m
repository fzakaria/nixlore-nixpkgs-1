From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.latest: 2.25 -> 2.26
Date: Sat, 15 Mar 2025 10:27:27 +0000
Message-ID: <388965.rc1996746418@nixpkgs.nixlore.dev>
In-Reply-To: <388965.rc1989167399@nixpkgs.nixlore.dev>
References: <388965@nixpkgs.nixlore.dev> <388965.rc1989167399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388965#discussion_r1996746418
X-GitHub-Login: roberth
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

Ah ok. I hope he's well.

I'm willing to assume the removal is ok, considering that it's a build time dependency, and it builds, but let's wait until Monday to give us an opportunity to handle this issue without potential for a minor(?) regression.
