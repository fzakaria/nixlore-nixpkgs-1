From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 17:25:52 +0000
Message-ID: <390984.rc2001582870@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001582870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -46,13 +57,20 @@ lib.makeExtensible (self: {
>    beets-minimal = self.beets.override { disableAllPlugins = true; };
>  
>    beets-unstable = callPackage ./common.nix {
> -    inherit python3Packages extraPatches;
> -    version = "2.2.0-unstable-2024-12-02";
> +    inherit python3Packages;
> +    extraPatches = [ ];
> +    version = "2.2.0-unstable-2025-03-12";

Please put the `version` attribute argument where it was.
