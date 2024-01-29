From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.rose-pine: init at unstable-2024-01-08
Date: Mon, 29 Jan 2024 15:02:24 +0000
Message-ID: <282379.rc1469726588@nixpkgs.nixlore.dev>
In-Reply-To: <282379.patch.44dac0666fdc@nixpkgs.nixlore.dev>
References: <282379@nixpkgs.nixlore.dev> <282379.patch.44dac0666fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282379#discussion_r1469726588
X-GitHub-Login: ambroisie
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

Let's keep the same formatting as the rest of the file

```suggestion
```
