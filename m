From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: change package naming
Date: Sat, 10 May 2025 13:21:06 +0000
Message-ID: <300712.rc2083145225@nixpkgs.nixlore.dev>
In-Reply-To: <300712.patch.0532932c8618@nixpkgs.nixlore.dev>
References: <300712@nixpkgs.nixlore.dev> <300712.patch.0532932c8618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300712#discussion_r2083145225
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -42,7 +42,7 @@ let
>      else "${k}=${builtins.toJSON v}");
>  in
>  stdenv.mkDerivation rec {
> -  pname = "godot";
> +  pname = "godot4";

`pname` should match top-level name. Which is `godot_4`.
The package name and package version separator is `_` in nixpkgs.
