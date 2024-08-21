From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: init at 0.33.1
Date: Wed, 21 Aug 2024 01:17:25 +0000
Message-ID: <318459.rc1724156217@nixpkgs.nixlore.dev>
In-Reply-To: <318459.patch.81bc42c9b801@nixpkgs.nixlore.dev>
References: <318459@nixpkgs.nixlore.dev> <318459.patch.81bc42c9b801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318459#discussion_r1724156217
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A smaller, simpler, portable pkg-config clone";
> +    homepage = "https://github.com/skeeto/u-config";
> +    license = lib.licenses.unlicense;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    platforms = lib.platforms.linux;

Can this be changed to

```suggestion
    platforms = lib.platforms.all;
```
