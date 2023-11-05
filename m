From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gut: 0.2.10 -> 0.3.0
Date: Sun, 05 Nov 2023 16:06:32 +0000
Message-ID: <264985.rc1382602281@nixpkgs.nixlore.dev>
In-Reply-To: <264985.patch.b840084e5889@nixpkgs.nixlore.dev>
References: <264985@nixpkgs.nixlore.dev> <264985.patch.b840084e5889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264985#discussion_r1382602281
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gut/default.nix b/pkgs/applications/version-management/gut/default.nix
> @@ -24,10 +24,10 @@ buildGoModule rec {
>  
>    passthru.updateScript = nix-update-script { };
>  
> -  meta = {
> +  meta = with lib; {
>      description = "An easy-to-use git client for Windows, macOS, and Linux";
>      homepage = "https://github.com/slackhq/go-audit";

the homepage does not seem correct
