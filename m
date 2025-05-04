From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: add missing exec in desktop entry
Date: Sun, 04 May 2025 06:46:57 +0000
Message-ID: <404034.rc2072535030@nixpkgs.nixlore.dev>
In-Reply-To: <404034.patch.5eee7d2cc2a8@nixpkgs.nixlore.dev>
References: <404034@nixpkgs.nixlore.dev> <404034.patch.5eee7d2cc2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404034#discussion_r2072535030
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -106,13 +104,6 @@ buildNpmPackage {
>      copyDesktopItems
>    ];
>  
> -  runtimeDependencies = [

Note: `runtimeDependencies` is removed following removal of `autoPatchelfHook` in previous PR
