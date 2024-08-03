From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Sat, 03 Aug 2024 01:23:12 +0000
Message-ID: <328635.rc1702427274@nixpkgs.nixlore.dev>
In-Reply-To: <328635.patch.b26b8512d6a9@nixpkgs.nixlore.dev>
References: <328635@nixpkgs.nixlore.dev> <328635.patch.b26b8512d6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328635#discussion_r1702427274
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "seamlessly restart your wayland compositor when it crashes";
> +    mainProgram = "wl-restart";
> +    license = lib.licenses.gpl3;
> +    homepage = "https://github.com/Ferdi265/wl-restart";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ _0x5a4 ];
> +  };
> +}

```suggestion
})
```
