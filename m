From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: adopt, cleanup
Date: Sun, 22 Jun 2025 04:00:04 +0000
Message-ID: <418487.rc2160215059@nixpkgs.nixlore.dev>
In-Reply-To: <418487.rc2160202386@nixpkgs.nixlore.dev>
References: <418487@nixpkgs.nixlore.dev> <418487.rc2160202386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418487#discussion_r2160215059
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "aja-video";
>      repo = "libajantv2";
> -    rev = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
> +    tag = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] version}";

Not sure what you mean by this: this PR is for (1) adding me as maintainer and (2) general cleanup.

I consider this part of general cleanup: it removes the ambiguity as to whether this is a branch name or a tag. See also https://github.com/NixOS/nixpkgs/pull/416156#discussion_r2142929031, where this was suggested to me.
