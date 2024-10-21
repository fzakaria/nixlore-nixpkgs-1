From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Mon, 21 Oct 2024 14:00:28 +0000
Message-ID: <350003.rc1808885985@nixpkgs.nixlore.dev>
In-Reply-To: <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev> <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#discussion_r1808885985
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
> @@ -42,6 +43,24 @@ stdenv.mkDerivation rec {
>      sha256 = "00aakpmr67r72l1h3jpkaw83p1a2mjjvfk635yy5c1nss3ji1qjm";
>    };
>  
> +  patches = [
> +    (fetchpatch {

`fetchpatch2` is the new and improved version (`fetchpatch` is there for compatibility).
