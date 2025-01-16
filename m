From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Thu, 16 Jan 2025 13:05:30 +0000
Message-ID: <373897.rc1918491540@nixpkgs.nixlore.dev>
In-Reply-To: <373897.rc1917570915@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev> <373897.rc1917570915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#discussion_r1918491540
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-player";
> +    description = "Media player for the COSMIC Desktop Environment";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ahoneybun ];
> +    platforms = platforms.linux;
> +    mainProgram = "cosmic-player";
> +  };

So like this?:

```
  meta = {
    maintainers = with lib.maintainers; [ ahoneybun ];
    license = licenses.gpl3Only;
  };
```
