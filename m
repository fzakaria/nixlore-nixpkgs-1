From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 10:02:29 +0000
Message-ID: <337548.rc1872971741@nixpkgs.nixlore.dev>
In-Reply-To: <337548.rc1872654024@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev> <337548.rc1872654024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1872971741
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asset-ripper/package.nix b/pkgs/by-name/as/asset-ripper/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "AssetRipper";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "AssetRipper";
> +    repo = "AssetRipper";
> +    rev = "refs/tags/${finalAttrs.version}";

I've tried rebasing locally and it doesn't build. I think the fault is in Nixpkgs, but I haven't finished bisecting.
