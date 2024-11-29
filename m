From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Fri, 29 Nov 2024 09:06:20 +0000
Message-ID: <283278.rc1863190328@nixpkgs.nixlore.dev>
In-Reply-To: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1863190328
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Key remapper for X11 and Wayland";
> +    homepage = "https://github.com/k0kubun/xremap";
> +    changelog = "https://github.com/k0kubun/xremap/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    mainProgram = "xremap";
> +    maintainers = with maintainers; [ _0x4A6F ];
> +    platforms = platforms.linux;

```suggestion
  meta = {
    description = "Key remapper for X11 and Wayland";
    homepage = "https://github.com/k0kubun/xremap";
    changelog = "https://github.com/k0kubun/xremap/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.mit;
    mainProgram = "xremap";
    maintainers = with lib.maintainers; [ _0x4A6F ];
    platforms = lib.platforms.linux;
```
