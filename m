From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: 7.0.14 -> 7.0.18
Date: Mon, 15 Jul 2024 08:51:52 +0000
Message-ID: <318330.rc1677502153@nixpkgs.nixlore.dev>
In-Reply-To: <318330.patch.f3f528b4f2ee@nixpkgs.nixlore.dev>
References: <318330@nixpkgs.nixlore.dev> <318330.patch.f3f528b4f2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318330#discussion_r1677502153
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
> @@ -37,13 +37,9 @@ in stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    patches = [
> -    ../gcc-13.patch
> -    # https://www.virtualbox.org/changeset/100258/vbox
> +    #../gcc-13.patch

Can't we just get rid of this? The file doesn't exist anymore
