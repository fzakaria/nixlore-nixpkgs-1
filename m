From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Sat, 29 Mar 2025 18:11:21 +0000
Message-ID: <393066.rc2019908790@nixpkgs.nixlore.dev>
In-Reply-To: <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2019908790
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +      This program allows you to control the mouse pointer in Linux
> +      with the keyboard. It works in all Linux distributions, even those
> +      running with Wayland.
> +    '';
> +    homepage = "https://github.com/jbensmann/mouseless";
> +    changelog = "https://github.com/jbensmann/mouseless/releases/tag/v${version}";
> +    maintainers = with lib.maintainers; [ imsuck ];
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
```
