From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Tue, 14 May 2024 21:10:11 +0000
Message-ID: <295447.rc1600650174@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1599742060@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1599742060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1600650174
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -53,7 +53,7 @@ appimageTools.wrapAppImage rec {
>      changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/v${version}";
>      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ amesgen ];
> +    maintainers = with lib.maintainers; [ amesgen gcleroux ];

Ah thanks, I forgot to do that part
