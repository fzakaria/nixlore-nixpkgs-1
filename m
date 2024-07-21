From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Sun, 21 Jul 2024 13:41:00 +0000
Message-ID: <308854.rc1685742550@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1685742550
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    changelog = "https://github.com/CrealityOfficial/CrealityPrint/blob/v${versionChangelog}/README.md";
> +    description = "Creality 3D Printing Slicing Software";
> +    mainProgram = "creality-print";
> +    homepage = "https://www.creality.com";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ afresquet ];
> +  };

```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
