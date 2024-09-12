From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Thu, 12 Sep 2024 02:32:56 +0000
Message-ID: <336363.rc1756005408@nixpkgs.nixlore.dev>
In-Reply-To: <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.patch.9a09ad4ceb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1756005408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "SOCKS proxy server implementing some DPI bypass methods";
> +    homepage = "https://github.com/hufrea/byedpi";
> +    changelog = "https://github.com/hufrea/byedpi/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ averyanalex ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = with lib.platforms; linux ++ windows;
```

https://github.com/hufrea/byedpi/issues/17

The macros also only mentioned linux and windows.
