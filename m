From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yass: init at 2.5.0
Date: Thu, 17 Apr 2025 08:34:56 +0000
Message-ID: <393076.rc2048501107@nixpkgs.nixlore.dev>
In-Reply-To: <393076.patch.7b7513ed4cc5@nixpkgs.nixlore.dev>
References: <393076@nixpkgs.nixlore.dev> <393076.patch.7b7513ed4cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393076#discussion_r2048501107
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yass/package.nix b/pkgs/by-name/ya/yass/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    description = "Karaoke Editor for finetuning Ultrastar Songs";
> +    homepage = "http://yass-along.com/";
> +    downloadPage = "https://github.com/SarutaSan72/Yass";
> +    changelog = "https://github.com/SarutaSan72/Yass/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ _0x5a4 ];

```suggestion
    maintainers = with lib.maintainers; [ _0x5a4 ];
    mainProgram = "yass";
```
