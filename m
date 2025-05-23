From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andcli: init at 2.1.3
Date: Fri, 23 May 2025 13:55:12 +0000
Message-ID: <404465.rc2104651785@nixpkgs.nixlore.dev>
In-Reply-To: <404465.patch.007a2be65fdd@nixpkgs.nixlore.dev>
References: <404465@nixpkgs.nixlore.dev> <404465.patch.007a2be65fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404465#discussion_r2104651785
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/tjblackheart/andcli";
> +    description = "2FA TUI for your shell";
> +    changelog = "https://github.com/tjblackheart/andcli/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Cameo007 ];
> +    mainProgram = "andcli";
> +    platforms = lib.platforms.all;

```suggestion
```
Just remove it. `buildGoModule` sets available platforms.
