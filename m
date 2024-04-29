From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Mon, 29 Apr 2024 20:35:42 +0000
Message-ID: <307792.rc1583721905@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1583703831@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1583703831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1583721905
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
> @@ -27,6 +28,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script {};

Maybe. It works fine this way. I used it to update the version.

update.nix complains if it's not defined
