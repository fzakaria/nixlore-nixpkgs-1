From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinokio: init at 1.3.4
Date: Thu, 04 Jul 2024 04:40:22 +0000
Message-ID: <323643.rc1665106705@nixpkgs.nixlore.dev>
In-Reply-To: <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
References: <323643@nixpkgs.nixlore.dev> <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323643#discussion_r1665106705
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinokio/package.nix b/pkgs/by-name/pi/pinokio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  meta = with lib;{
> +    homepage = "https://pinokio.computer";
> +    description = "pinokio is a browser that lets you install, run, and programmatically control ANY application, automatically";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +
> +    mainProgram = "pinokio";

```suggestion
    mainProgram = "pinokio";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
