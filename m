From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-fzf: unstable-2023-07-06 -> unstable-2023-10-24
Date: Thu, 02 Nov 2023 01:49:21 +0000
Message-ID: <264878.rc1379494785@nixpkgs.nixlore.dev>
In-Reply-To: <264878.patch.5bf69e4eb248@nixpkgs.nixlore.dev>
References: <264878@nixpkgs.nixlore.dev> <264878.patch.5bf69e4eb248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264878#discussion_r1379494785
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -611,12 +611,12 @@ in rec {
> [...]
> +    version = "unstable-2023-10-24";
>      src = fetchFromGitHub {
>        owner = "sainnhe";
>        repo = "tmux-fzf";
> -      rev = "51081a2688579228d860b3cb410f4437e857fc6e";
> -      sha256 = "sha256-qElRHAbnZ+qRasvkfo+lKNahRHklvLOH0BmbQ1oyN6A=";
> +      rev = "d62b6865c0e7c956ad1f0396823a6f34cf7452a7";
> +      sha256 = "hVkSQYvBXrkXbKc98V9hwwvFp6z7/mX1K4N3N9j4NN4=";

Could you please use SRI hash instead?
https://nixos.org/manual/nixpkgs/unstable/#fetchurl
