From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 27 Feb 2025 14:45:39 +0000
Message-ID: <379095.rc1973725519@nixpkgs.nixlore.dev>
In-Reply-To: <379095.patch.930539872994@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.patch.930539872994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1973725519
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +        -o libwemeetwrap.so wrap.c -D WRAP_FORCE_SINK_HARDWARE
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +      install -Dm755 ./libwemeetwrap.so $out/lib/libwemeetwrap.so
> +      runHook postInstall

```suggestion
      runHook preInstall
      
      install -Dm755 ./libwemeetwrap.so $out/lib/libwemeetwrap.so
      
      runHook postInstall
```
