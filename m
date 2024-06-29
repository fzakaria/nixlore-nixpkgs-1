From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swap-keys: init at 1.0.0
Date: Sat, 29 Jun 2024 05:48:51 +0000
Message-ID: <323070.rc1659609348@nixpkgs.nixlore.dev>
In-Reply-To: <323070.patch.0e22feba9dce@nixpkgs.nixlore.dev>
References: <323070@nixpkgs.nixlore.dev> <323070.patch.0e22feba9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323070#discussion_r1659609348
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/swap-keys.nix b/pkgs/tools/inputmethods/interception-tools/swap-keys.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/amfranz/swap-keys";
> +    description = "Swap arbitrary pairs of keys";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ chairbender ];
> +    platforms = platforms.linux;
> +    mainProgram = "swap-keys";
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/amfranz/swap-keys";
    description = "Swap arbitrary pairs of keys";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ chairbender ];
    platforms = lib.platforms.linux;
    mainProgram = "swap-keys";
  };
```
