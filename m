From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Sat, 02 Nov 2024 14:09:42 +0000
Message-ID: <341468.rc1826575494@nixpkgs.nixlore.dev>
In-Reply-To: <341468.patch.7db19a922e76@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev> <341468.patch.7db19a922e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1826575494
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canvasdraw/package.nix b/pkgs/by-name/ca/canvasdraw/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    install -m644 ../lib/*/lib*.so "$out/lib"
> +    install -m755 -d "$out/include"
> +    install -m644 ../include/* "$out/include"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "C platform-independent graphics library, aka canvasdraw";

```suggestion
    description = "C platform-independent graphics library";
```
