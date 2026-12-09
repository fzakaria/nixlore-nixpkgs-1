From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Wed, 09 Dec 2026 13:42:50 +0000
Message-ID: <599227.rc4857381704@nixpkgs.nixlore.dev>
In-Reply-To: <599227.rc4842290919@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev> <599227.rc4842290919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#discussion_r4857381704
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209134250.ERNQdohZlS-Xj1ohjNJD7FfVFpbQvO0nwasVR6GhZdI@z>

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -37,6 +281,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ andrewfield ];
>      mainProgram = "iw4x-launcher";
> -    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    platforms = lib.platforms.linux;

Just marking it as broken so users get a warning is fine then :)
