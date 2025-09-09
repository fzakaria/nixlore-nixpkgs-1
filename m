From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Tue, 09 Sep 2025 13:42:57 +0000
Message-ID: <420035.rc2333682285@nixpkgs.nixlore.dev>
In-Reply-To: <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev> <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#discussion_r2333682285
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    homepage = "https://pixieditor.com";
> +    changelog = "https://github.com/PixiEditor/PixiEditor/releases/tag/${finalAttrs.version}";
> +    mainProgram = "pixieditor";
> +    license = lib.licenses.lgpl3Only;
> +    maintainers = with lib.maintainers; [
> +      griffi-gh
> +    ];
> +    platforms = lib.platforms.linux;

`buildDotnetModule` already sets this, and I don't think we need to arbitrarily limit it.

```suggestion
```
