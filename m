From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Sat, 27 Jul 2024 18:06:17 +0000
Message-ID: <325656.rc1693998472@nixpkgs.nixlore.dev>
In-Reply-To: <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev> <325656.patch.69df11a3d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#discussion_r1693998472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "A fast, feature-complete bar for dwl";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ lonyelon ];
> +    platforms = lib.platforms.linux;

```suggestion
    inherit (wayland.meta) platforms;
```
