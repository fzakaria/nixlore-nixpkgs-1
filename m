From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Tue, 14 May 2024 09:57:57 +0000
Message-ID: <295447.rc1599742060@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1599742060
X-GitHub-Login: amesgen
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

Note that you need to [add youself to the `maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer); currently, ofborg is failing because you are not in there.
