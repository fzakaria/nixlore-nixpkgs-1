From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: init at 0.9.15
Date: Sat, 04 Jan 2025 16:06:48 +0000
Message-ID: <365059.rc1903119805@nixpkgs.nixlore.dev>
In-Reply-To: <365059.rc1895203173@nixpkgs.nixlore.dev>
References: <365059@nixpkgs.nixlore.dev> <365059.rc1895203173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365059#discussion_r1903119805
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      platform—even offline. Lockbook encrypts files so even we
> +      can’t see them, but don’t take our word for it:
> +      Lockbook is 100% open-source.
> +    '';
> +    homepage = "https://lockbook.net";
> +    license = lib.licenses.unlicense;
> +    platforms = lib.platforms.linux;
> +    changelog = "https://github.com/lockbook/lockbook/releases";

```suggestion
    changelog = "https://github.com/lockbook/lockbook/releases/tag/${version}";
```
