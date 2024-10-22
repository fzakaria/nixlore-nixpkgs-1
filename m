From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guestfs-tools: 1.52.0 -> 1.52.2
Date: Tue, 22 Oct 2024 13:26:08 +0000
Message-ID: <350431.rc1810727162@nixpkgs.nixlore.dev>
In-Reply-To: <350431.patch.1d1707456a0f@nixpkgs.nixlore.dev>
References: <350431@nixpkgs.nixlore.dev> <350431.patch.1d1707456a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350431#discussion_r1810727162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -105,11 +106,18 @@ stdenv.mkDerivation rec {
> [...]
> +    license = with lib.licenses; [ gpl2Plus lgpl21Plus ];
>      homepage = "https://libguestfs.org/";
> +    changelog = "https://www.libguestfs.org/guestfs-tools-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
>      maintainers = [ ];
> -    platforms = platforms.linux;
> +    platforms = lib.platforms.linux;
>    };
> -}

same here
