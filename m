From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlayed: init at 0.5.0
Date: Tue, 10 Sep 2024 21:50:55 +0000
Message-ID: <340991.rc1752771249@nixpkgs.nixlore.dev>
In-Reply-To: <340991.patch.19618599793f@nixpkgs.nixlore.dev>
References: <340991@nixpkgs.nixlore.dev> <340991.patch.19618599793f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340991#discussion_r1752771249
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overlayed/package.nix b/pkgs/by-name/ov/overlayed/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  meta = {
> +    description = "Modern discord voice chat overlay";
> +    homepage = "https://github.com/overlayeddev/overlayed";
> +    changelog = "https://github.com/overlayeddev/overlayed/releases/tag/v${version}";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "overlayed ";

```suggestion
    mainProgram = "overlayed";
```
