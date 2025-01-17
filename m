From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Fri, 17 Jan 2025 11:19:14 +0000
Message-ID: <373897.rc1920033525@nixpkgs.nixlore.dev>
In-Reply-To: <373897.rc1917570915@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev> <373897.rc1917570915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#discussion_r1920033525
X-GitHub-Login: a-kenji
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

```
maintainers = with lib.maintainers; [ ahoneybun ];
```

Closely scoped is acceptable I believe.
