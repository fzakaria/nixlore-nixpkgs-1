From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma: init at 124.1.16
Date: Sat, 03 Aug 2024 01:14:59 +0000
Message-ID: <326393.rc1702425418@nixpkgs.nixlore.dev>
In-Reply-To: <326393.patch.8c54ede9e92a@nixpkgs.nixlore.dev>
References: <326393@nixpkgs.nixlore.dev> <326393.patch.8c54ede9e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326393#discussion_r1702425418
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma/package.nix b/pkgs/by-name/fi/figma/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = with lib; {
> +    description = "Collaborative application for interface design";
> +    homepage = "https://figma.com/";
> +    license = licenses.unfree;
> +    platforms = platforms.darwin;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ nebula ];
> +  };

- #208242

```suggestion
  meta = {
    description = "Collaborative application for interface design";
    homepage = "https://figma.com/";
    license = lib.licenses.unfree;
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ nebula ];
  };
```
