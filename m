From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: 4.14.0 -> 4.15.0
Date: Sun, 02 Mar 2025 15:38:34 +0000
Message-ID: <385981.rc1976656018@nixpkgs.nixlore.dev>
In-Reply-To: <385981.patch.cd050d2385f1@nixpkgs.nixlore.dev>
References: <385981@nixpkgs.nixlore.dev> <385981.patch.cd050d2385f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385981#discussion_r1976656018
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
> @@ -104,6 +105,7 @@ stdenv.mkDerivation rec {
>  
>    autoPatchelfIgnoreMissingDeps = [
>      "libc.musl-x86_64.so.1"
> +    "libpython3.11.so.1.0"

Is this safe at runtime? Should `pytohn311` be added?
