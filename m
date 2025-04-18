From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: 2.0.2 -> 2.0.2-unstable-2024-12-26
Date: Fri, 18 Apr 2025 13:36:07 +0000
Message-ID: <399582.rc2050637038@nixpkgs.nixlore.dev>
In-Reply-To: <399582.patch.0ccdcc9f24d9@nixpkgs.nixlore.dev>
References: <399582@nixpkgs.nixlore.dev> <399582.patch.0ccdcc9f24d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399582#discussion_r2050637038
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taxi/package.nix b/pkgs/by-name/ta/taxi/package.nix
> @@ -1,58 +1,56 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "taxi";
> -  version = "2.0.2";
> +  version = "2.0.2-unstable-2024-12-26";
>  
>    src = fetchFromGitHub {
>      owner = "Alecaddd";

Do you mind also updating `src` and `meta.homepage` to https://github.com/ellie-commons/taxi/, and `meta.mainProgram` to `io.github.ellie_commons.taxi`?
