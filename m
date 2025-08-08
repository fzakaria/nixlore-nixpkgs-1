From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Fri, 08 Aug 2025 07:22:39 +0000
Message-ID: <397211.rc2262149021@nixpkgs.nixlore.dev>
In-Reply-To: <397211.rc2116293117@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev> <397211.rc2116293117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#discussion_r2262149021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
> @@ -4,6 +4,11 @@
>    fetchurl,
>    callPackage,
>    autoPatchelfHook,
> +  cpio,
> +  gzip,
> +  makeWrapper,

@siraben This hasn't been addressed so far.
