From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Thu, 03 Jul 2025 13:43:09 +0000
Message-ID: <420296.rc2182835282@nixpkgs.nixlore.dev>
In-Reply-To: <420296.patch.c675af8ef1be@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev> <420296.patch.c675af8ef1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#discussion_r2182835282
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -2,61 +2,57 @@
> [...]
>  
>    patches = [
> -    # the upstream package only uses poetry for dependency management, not for package definition
> -    # this patch makes the package installable via poetry-core
> -    (replaceVars ./make-installable.patch {
> -      inherit version;
> -    })
> +    # this patch makes the package installable via hatchling

Please consider opening an upstream PR for this
