From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Fri, 04 Jul 2025 12:48:34 +0000
Message-ID: <422396.rc2185288303@nixpkgs.nixlore.dev>
In-Reply-To: <422396.patch.b5c766ecefa1@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev> <422396.patch.b5c766ecefa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#discussion_r2185288303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysbar/package.nix b/pkgs/by-name/sy/sysbar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    description = "Modular status bar for wayland";
> +    homepage = "https://github.com/System64fumo/sysbar";
> +    license = lib.licenses.wtfpl;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "sysbar";
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```

This closes `(finalAttrs: {`.
