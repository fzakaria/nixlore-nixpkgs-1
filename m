From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Mon, 17 Mar 2025 14:14:35 +0000
Message-ID: <390376.rc1998832612@nixpkgs.nixlore.dev>
In-Reply-To: <390376.patch.585b79059bcf@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.patch.585b79059bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r1998832612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
> @@ -68,8 +69,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  passthru.tests = {
> -    inherit (pkgsi686Linux) intel-media-driver;
> +  passthru = {
> +    tests = {
> +      inherit (pkgsi686Linux) intel-media-driver;
> +    };
> +    updateScript = nix-update-script { };

same as above
