From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 17:07:04 +0000
Message-ID: <387888.rc2003848052@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2003848052
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    changelog = "https://github.com/BitBoxSwiss/bitbox-bridge/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      izelnakri
> +      tensor5
> +    ];
> +    mainProgram = "bitbox-bridge";
> +    platforms = with lib.platforms; darwin ++ linux;

```suggestion
    platforms = lib.platforms.unix;
```
