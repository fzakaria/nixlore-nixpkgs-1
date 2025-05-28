From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraspace: update gems to latest versions
Date: Wed, 28 May 2025 00:59:10 +0000
Message-ID: <411167.rc2110635006@nixpkgs.nixlore.dev>
In-Reply-To: <411167@nixpkgs.nixlore.dev>
References: <411167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411167#discussion_r2110635006
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraspace/package.nix b/pkgs/by-name/te/terraspace/package.nix
> @@ -28,11 +28,11 @@ stdenv.mkDerivation {
> [...]
>  
> -  passthru.updateScript = bundlerUpdateScript "terraspace";
> +  passthru.updateScript = bundlerUpdateScript pname;
>  
>    meta = with lib; {
>      description = "Terraform framework that provides an organized structure, and keeps your code DRY";
> -    mainProgram = "terraspace";
> +    mainProgram = pname;

please revert the use of pname
