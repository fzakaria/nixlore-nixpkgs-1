From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Sat, 07 Dec 2024 06:56:07 +0000
Message-ID: <337548.rc1874346139@nixpkgs.nixlore.dev>
In-Reply-To: <337548.rc1872657812@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev> <337548.rc1872657812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1874346139
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asset-ripper/package.nix b/pkgs/by-name/as/asset-ripper/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +
> +buildDotnetModule (finalAttrs: {
> +  pname = "AssetRipper";
> +  version = "1.1.3";

I tried updating, but `fetch-deps` wasn't working, and in fact it's not working for 1.1.3 i.e. at cdfc9705b45c8d707d1b39b52df04dee1779ca0b without changes. How did you generate `deps.nix`?

edit: Opened #363497.
