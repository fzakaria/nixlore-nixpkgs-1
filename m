From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wyoming-faster-whisper: 2.2.0 -> 2.4.0; wyoming-piper: 1.5.0 -> 1.5.2; python312Packages.wyoming: 1.5.4 -> 1.6.0
Date: Fri, 24 Jan 2025 04:29:34 +0000
Message-ID: <364274.rc1928073494@nixpkgs.nixlore.dev>
In-Reply-To: <364274.patch.0e327a55fea4@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev> <364274.patch.0e327a55fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274#discussion_r1928073494
X-GitHub-Login: arcnmx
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

Similar issue here, parenthesis appear to be on the wrong line... was this tested? :disappointed:
