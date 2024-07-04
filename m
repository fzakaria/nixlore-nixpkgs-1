From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfie: init at 4.2
Date: Thu, 04 Jul 2024 16:16:38 +0000
Message-ID: <321007.rc1665892855@nixpkgs.nixlore.dev>
In-Reply-To: <321007.patch.920eac097f5c@nixpkgs.nixlore.dev>
References: <321007@nixpkgs.nixlore.dev> <321007.patch.920eac097f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321007#discussion_r1665892855
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
> +    homepage = "http://greenfishsoftware.org/gfie.php";
> +    license = with lib.licenses; [ gpl3 ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    platforms = ["x86_64-linux"];
> +    mainProgram = "gfie";

```suggestion
    mainProgram = "gfie";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
