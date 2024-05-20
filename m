From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Mon, 20 May 2024 10:02:19 +0000
Message-ID: <290458.rc1606542075@nixpkgs.nixlore.dev>
In-Reply-To: <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1606542075
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.geeks3d.com/furmark/v2/";
> +    license = licenses.unfree;
> +    mainProgram = "FurMark_GUI";
> +    maintainers = with maintainers; [ surfaceflinger ];
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
    license = lib.licenses.unfree;
    mainProgram = "FurMark_GUI";
    maintainers = with lib.maintainers; [ surfaceflinger ];
    platforms = [ "i686-linux" "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
