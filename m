From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-discord-presence: init at 0.8.0
Date: Fri, 04 Jul 2025 04:01:36 +0000
Message-ID: <410264.rc2184273769@nixpkgs.nixlore.dev>
In-Reply-To: <410264.patch.537e9ee383a2@nixpkgs.nixlore.dev>
References: <410264@nixpkgs.nixlore.dev> <410264.patch.537e9ee383a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410264#discussion_r2184273769
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-2hQHhrbUYKDtFX8ZiDpVYrd9/g6bCi9XL0VwKDWFE+s=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Discord rich presence for Zed";
> +    homepage = "https://github.com/xhyrom/zed-discord-presence";
> +    changelog = "https://github.com/xhyrom/zed-discord-presence/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/xhyrom/zed-discord-presence/releases/tag/${finalAttrs.src.tag}";
```
