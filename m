From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: fix meta license information (#269788)
Date: Fri, 01 Dec 2023 16:51:58 +0000
Message-ID: <269823.rc1412356876@nixpkgs.nixlore.dev>
In-Reply-To: <269823.patch.5b7ae3565de3@nixpkgs.nixlore.dev>
References: <269823@nixpkgs.nixlore.dev> <269823.patch.5b7ae3565de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269823#discussion_r1412356876
X-GitHub-Login: SuperSandro2000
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

Don't you think we can also throw out the extra new lines?
