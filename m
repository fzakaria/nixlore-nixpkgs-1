From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.64.0
Date: Sun, 08 Jun 2025 05:29:45 +0000
Message-ID: <385535.rc2134424949@nixpkgs.nixlore.dev>
In-Reply-To: <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
References: <385535@nixpkgs.nixlore.dev> <385535.patch.418252b2bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385535#discussion_r2134424949
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  meta = {
> +    description = "Swiss army knife of lossless video/audio editing";
> +    homepage = "https://github.com/mifi/lossless-cut";
> +    changelog = "https://github.com/mifi/lossless-cut/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "losslesscut";
> +    platforms = with lib.platforms; [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ KSJ2000 ];
> +    license = with lib.licenses; [ gpl2Only ];

```suggestion
    license = lib.licenses.gpl2Only;
```
