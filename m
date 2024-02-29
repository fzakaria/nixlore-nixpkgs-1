From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 14:32:26 +0000
Message-ID: <289642.rc1507683281@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1507683281
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      DeltaTouch is a messenger for Ubuntu Touch based on Delta Chat core.
> +      Delta Chat works over email.
> +    '';
> +    homepage = "https://codeberg.org/lk108/deltatouch";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ maintainers.link2xt ];
> +    mainProgram = "deltatouch";
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```

Unless there's also supposed to be support for Windows, macOS, embedded systemd etc. Though most of the Lomiri stuff doesn't support those platforms either. :wink:
