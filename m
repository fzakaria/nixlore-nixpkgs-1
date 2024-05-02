From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 13:41:02 +0000
Message-ID: <307683.rc1587657244@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1585513133@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1585513133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587657244
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "radiance";
> +  version = "5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBNL-ETA";
> +    repo = pname;
> +    rev = "3be7601c";

Oof, this version doesn't build. The newer 6.0 pre release versions do build successfully. Is it legit to use one of these?
