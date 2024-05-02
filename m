From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 13:27:28 +0000
Message-ID: <307683.rc1587637035@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1585513133@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1585513133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587637035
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

Thanks for the catch. Not sure where I even got that commit from 😱
