From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: fix meta license information (#269788)
Date: Sat, 02 Dec 2023 08:45:41 +0000
Message-ID: <269823.rc1412764334@nixpkgs.nixlore.dev>
In-Reply-To: <269823.rc1412356876@nixpkgs.nixlore.dev>
References: <269823@nixpkgs.nixlore.dev> <269823.rc1412356876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269823#discussion_r1412764334
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
>  
>    passthru.tests = { inherit (nixosTests) sudo; };
>  
> -  meta = {
> +  meta = with lib; {
>      description = "A command to run commands as root";

Done.
