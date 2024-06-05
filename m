From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Wed, 05 Jun 2024 07:35:52 +0000
Message-ID: <316457.rc1627160200@nixpkgs.nixlore.dev>
In-Reply-To: <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1627160200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -818,4 +818,23 @@ in rec {
> [...]
> +    pluginName = "tmux-nova";
> +    rtpFilePath = "nova.tmux";
> +    version = "1.2.0";
> +    src = fetchFromGitHub {
> +      owner = "o0th";
> +      repo = "tmux-nova";
> +      rev = "v${version}";
> +      sha256 = "16llz3nlyw88lyd8mmj27i0ncyhpfjj5c1yikngf7nxcqsbjmcnh";

For next time, use `hash` instead.
