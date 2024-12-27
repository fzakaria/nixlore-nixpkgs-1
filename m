From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: auto-update
Date: Fri, 27 Dec 2024 23:30:31 +0000
Message-ID: <364201.rc1898749537@nixpkgs.nixlore.dev>
In-Reply-To: <364201.patch.e47ede3ea4ef@nixpkgs.nixlore.dev>
References: <364201@nixpkgs.nixlore.dev> <364201.patch.e47ede3ea4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364201#discussion_r1898749537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -146,15 +146,6 @@ super: lib.trivial.pipe super [
>      meta.maintainers = with lib.maintainers; [ andersk ];
>    }))
>  
> -  (patchExtension "tophat@fflewddur.github.io" (old: {
> -    patches = [
> -      (substituteAll {
> -        src = ./extensionOverridesPatches/tophat_at_fflewddur.github.io.patch;

The file should be removed too?
