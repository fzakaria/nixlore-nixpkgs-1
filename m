From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] betterdisplaycli: init at v1.0.1
Date: Sat, 14 Dec 2024 09:59:19 +0000
Message-ID: <365137.rc1885004884@nixpkgs.nixlore.dev>
In-Reply-To: <365137.r2503770334@nixpkgs.nixlore.dev>
References: <365137@nixpkgs.nixlore.dev> <365137.r2503770334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365137#discussion_r1885004884
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Simple CLI access for BetterDisplay";
> +    homepage = "https://github.com/waydabber/betterdisplaycli";
> +    license = lib.licenses.mit;
> +    mainProgram = "betterdisplaycli";
> +    maintainers = [ lib.maintainers.quinneden ];
> +    platforms = [ "darwin" ];

```suggestion
    platforms = lib.platforms.darwin;
```
