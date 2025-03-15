From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: fix update
Date: Sat, 15 Mar 2025 21:25:57 +0000
Message-ID: <390174.rc1997335248@nixpkgs.nixlore.dev>
In-Reply-To: <390174.patch.45a4603ea179@nixpkgs.nixlore.dev>
References: <390174@nixpkgs.nixlore.dev> <390174.patch.45a4603ea179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390174#discussion_r1997335248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
> @@ -20,28 +20,10 @@ buildRubyGem rec {
>      substituteInPlace $out/bin/bundle --replace-fail "activate_bin_path" "bin_path"
>    '';
>  
> -  nativeInstallCheckInputs = [
> -    versionCheckHook

Having booth the versionCheckHook and passthru.tests.version is kinda pointless but why remove both? Why not keep the versionCheckHook ?
