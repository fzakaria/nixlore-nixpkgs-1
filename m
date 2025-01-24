From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wyoming-faster-whisper: 2.2.0 -> 2.4.0; wyoming-piper: 1.5.0 -> 1.5.2; python312Packages.wyoming: 1.5.4 -> 1.6.0
Date: Fri, 24 Jan 2025 13:25:42 +0000
Message-ID: <364274.rc1928675647@nixpkgs.nixlore.dev>
In-Reply-To: <364274.rc1928073494@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev> <364274.rc1928073494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274#discussion_r1928675647
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/openwakeword.nix b/nixos/modules/services/home-automation/wyoming/openwakeword.nix
> @@ -127,15 +116,34 @@ in
> [...]
> +          ++ concatMap (
> +            dir:
> +            [
> +              "--custom-model-dir"
> +              (toString dir)
> +            ]
> +              cfg.customModelsDirectories
> +          )

I can feel your frustration. As maintainers, especially the active ones that merge hundreds of PRs, we dont have a perfect hit rate, if you want to try to keep up with the sheer mass of changes, you cant always test everything.
I know it breaks my heart everytime i make a mistake. If you have time to make a PR, im sure he will help you merge it very fast :-)
Thank you for taking the time to report.
