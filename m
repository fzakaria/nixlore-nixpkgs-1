From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Tue, 02 Jul 2024 16:40:48 +0000
Message-ID: <288895.rc1662853425@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1662853425
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Rainbow table generator used for password cracking";
> +    homepage = "http://project-rainbowcrack.com";
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    license = "licenses.unfree";
> +    mainProgram = "rcrack";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = [ "x86_64-linux" ];
```
