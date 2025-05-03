From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmctl: 1.14.7 -> 2.2.0
Date: Sat, 03 May 2025 22:07:53 +0000
Message-ID: <403384.rc2072474339@nixpkgs.nixlore.dev>
In-Reply-To: <403384.patch.b7a480e827b4@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev> <403384.patch.b7a480e827b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384#discussion_r2072474339
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
> @@ -35,36 +31,25 @@ buildGoModule rec {
> [...]
> -    '';
> -
> -  passthru.updateScript = nix-update-script { };
> +  '';
> 
>    meta = with lib; {
> -    description = "CLI tool for managing cert-manager service on Kubernetes clusters";
> +    description = "`cmctl` is the command line utility that makes cert-manager'ing easier.";

Please make sure the description follows the style described in the manual https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
