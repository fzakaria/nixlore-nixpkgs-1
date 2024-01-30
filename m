From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.rose-pine: init at unstable-2024-01-08
Date: Tue, 30 Jan 2024 07:49:43 +0000
Message-ID: <282379.rc1470721038@nixpkgs.nixlore.dev>
In-Reply-To: <282379.rc1469726588@nixpkgs.nixlore.dev>
References: <282379@nixpkgs.nixlore.dev> <282379.rc1469726588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282379#discussion_r1470721038
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -534,6 +534,24 @@ in rec {
> [...]
> +    rtpFilePath = "rose-pine.tmux";
> +    src = fetchFromGitHub {
> +      owner = "rose-pine";
> +      repo = "tmux";
> +      rev = "dd6d01338ac4afeb96542dcf24e4a7fe179b69e6";
> +      sha256 = "sha256-Tccb4VjdotOSw7flJV4N0H4557NxRhXiCecZBPU9ICQ=";
> +    };
> +

Sorry will fix!
