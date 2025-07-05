From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-minimon: init at 0.8.0
Date: Sat, 05 Jul 2025 08:54:13 +0000
Message-ID: <422072.rc2186983218@nixpkgs.nixlore.dev>
In-Reply-To: <422072.patch.8acd25098a32@nixpkgs.nixlore.dev>
References: <422072@nixpkgs.nixlore.dev> <422072.patch.8acd25098a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422072#discussion_r2186983218
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    changelog = "https://github.com/cosmic-utils/minimon-applet/releases/tag/v${finalAttrs.version}";
> +    description = "COSMIC applet for displaying CPU/Memory/Network/Disk/GPU usage in the Panel or Dock";
> +    homepage = "https://github.com/cosmic-utils/minimon-applet";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "cosmic-applet-minimon";
> +    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion
```
