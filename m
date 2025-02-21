From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.cowboy: init at 0-unstable-2021-05-11
Date: Fri, 21 Feb 2025 19:22:39 +0000
Message-ID: <367741.rc1966054133@nixpkgs.nixlore.dev>
In-Reply-To: <367741.patch.fa58f0c5fc23@nixpkgs.nixlore.dev>
References: <367741@nixpkgs.nixlore.dev> <367741.patch.fa58f0c5fc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367741#discussion_r1966054133
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -173,6 +173,27 @@ in rec {
> [...]
> +      rev = "75702b6d0a866769dd14f3896e9d19f7e0acd4f2";
> +      hash = "sha256-KJNsdDLqT2Uzc25U4GLSB2O1SA/PThmDj9Aej5XjmJs=";
> +    };
> +    meta = {
> +      homepage = "https://github.com/tmux-plugins/tmux-cowboy";
> +      description = "Kill hanging processes fast";
> +      longDescription = ''
> +        Just kill that damned stale process! Send a signal to a process running inside a current pane.

```suggestion
        Just kill that stale process! Send a signal to a process running inside a current pane.
```
not appropriate
