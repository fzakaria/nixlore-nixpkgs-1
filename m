From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Fri, 27 Jun 2025 04:49:01 +0000
Message-ID: <419729.rc2170773375@nixpkgs.nixlore.dev>
In-Reply-To: <419729.patch.edc4fedd7f01@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev> <419729.patch.edc4fedd7f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#discussion_r2170773375
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
> @@ -2,35 +2,59 @@
> [...]
> +      - MacBook Air 15" (M2)
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [
> +      normalcea
> +      yuka
> +    ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ "aarch64-linux" ];
```

https://github.com/chadmed/triforce?tab=readme-ov-file#why

Doesn't make sense on other architectures; doesn't make sense on macOS
