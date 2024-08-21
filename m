From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-discord: init at 1.6.1
Date: Wed, 21 Aug 2024 11:59:24 +0000
Message-ID: <336301.rc1724928577@nixpkgs.nixlore.dev>
In-Reply-To: <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
References: <336301@nixpkgs.nixlore.dev> <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336301#discussion_r1724928577
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-discord.nix b/pkgs/applications/video/mpv/scripts/mpv-discord.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cross-platform Discord Rich Presence integration for mpv with no external dependencies";
> +    homepage = "https://github.com/tnychn/mpv-discord";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ bddvlpr ];

```suggestion
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    maintainers = lib.with maintainers; [ bddvlpr ];
```
