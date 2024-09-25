From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Wed, 25 Sep 2024 22:37:42 +0000
Message-ID: <344515.rc1776067183@nixpkgs.nixlore.dev>
In-Reply-To: <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1776067183
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Wayland protocols but much more iterative";
> +    homepage = "https://github.com/misyltoad/frog-protocols";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Scrumplex ];
> +    mainProgram = "frog-protocols";
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    pkgConfigModules = [ "frog-protocols" ];
```
This is used for the above test
