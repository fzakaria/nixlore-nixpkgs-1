From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sat, 01 Jun 2024 16:33:25 +0000
Message-ID: <316457.rc1623248156@nixpkgs.nixlore.dev>
In-Reply-To: <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623248156
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -818,4 +818,22 @@ in rec {
> [...]
> +      sha256 = "16llz3nlyw88lyd8mmj27i0ncyhpfjj5c1yikngf7nxcqsbjmcnh";
> +    };
> +    meta = with lib; {
> +      homepage = "https://github.com/o0th/tmux-nova";
> +      description = "tmux-nova theme";
> +      license = licenses.mit;
> +      platforms = platforms.unix;
> +      maintainers = with maintainers; [ o0th ];

Please add yourself to the [maintainers](https://github.com/o0th/nixpkgs/blob/add-tmux-nova/maintainers/maintainer-list.nix) file, check out the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

```
       error: undefined variable 'o0th'

          835|       platforms = platforms.unix;
          836|       maintainers = with maintainers; [ o0th ];
             |                                         ^
          837|     };
```
