From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synchrony: init at 2.4.5
Date: Fri, 01 Nov 2024 10:50:05 +0000
Message-ID: <352833.rc1825693193@nixpkgs.nixlore.dev>
In-Reply-To: <352833.patch.a9ffe7e3e5f1@nixpkgs.nixlore.dev>
References: <352833@nixpkgs.nixlore.dev> <352833.patch.a9ffe7e3e5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352833#discussion_r1825693193
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Simple deobfuscator for mangled or obfuscated JavaScript files";
> +    homepage = "https://deobfuscate.relative.im/";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = nodejs.meta.platforms;
```
