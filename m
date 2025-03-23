From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 21:43:25 +0000
Message-ID: <392449.rc2009264522@nixpkgs.nixlore.dev>
In-Reply-To: <392449.patch.4dcf0974507e@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev> <392449.patch.4dcf0974507e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#discussion_r2009264522
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alterware-launcher/package.nix b/pkgs/by-name/al/alterware-launcher/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    description = "Official launcher for AlterWare Call of Duty mods";
> +    homepage = "https://github.com/mxve/alterware-launcher";
> +    changelog = "https://github.com/mxve/alterware-launcher/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "alterware-launcher";

```suggestion
    mainProgram = "alterware-launcher";
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
