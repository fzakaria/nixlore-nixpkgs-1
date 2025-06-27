From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Fri, 27 Jun 2025 21:56:40 +0000
Message-ID: <419421.rc2172918008@nixpkgs.nixlore.dev>
In-Reply-To: <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.patch.9d712bafa187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2172918008
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "A portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";
> +    homepage = "https://github.com/isledecomp/isle-portable";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.all;

Sorry if I don't understand the `platforms` meta-attribute well enough, but isn't this only supported on windows, MacOS and linux? I.e. no FreeBSD, Redox etc.
