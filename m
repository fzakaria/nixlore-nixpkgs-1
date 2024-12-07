From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Sat, 07 Dec 2024 22:19:13 +0000
Message-ID: <337548.rc1874572767@nixpkgs.nixlore.dev>
In-Reply-To: <337548.rc1872657812@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev> <337548.rc1872657812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1874572767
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

I got ~~1.1.7~~ 1.1.8 building. https://github.com/YoshiRulz/nixpkgs/commit/2dc01fcca8bbd22a11ce1acbcda1275eb4939b95
