From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minbrowser: init at 1.34.1
Date: Wed, 12 Mar 2025 16:00:02 +0000
Message-ID: <387603.rc1991819973@nixpkgs.nixlore.dev>
In-Reply-To: <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev> <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603#discussion_r1991819973
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fast, minimal browser that protects your privacy";
> +    homepage = "https://github.com/minbrowser/min";
> +    changelog = "https://github.com/minbrowser/min/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ kashw2 ];

```suggestion
    maintainers = with lib.maintainers; [ kashw2 ];
    mainProgram = "min";
    platforms = [ "x86_64-linux" ];
```
