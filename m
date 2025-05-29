From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpeg2png: init at 1.02
Date: Thu, 29 May 2025 14:26:01 +0000
Message-ID: <411817.rc2114090449@nixpkgs.nixlore.dev>
In-Reply-To: <411817.patch.09d623a34484@nixpkgs.nixlore.dev>
References: <411817@nixpkgs.nixlore.dev> <411817.patch.09d623a34484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411817#discussion_r2114090449
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpeg2png/package.nix b/pkgs/by-name/jp/jpeg2png/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "Silky smooth JPEG decoding";
> +    homepage = "https://github.com/ThioJoe/jpeg2png";
> +    changelog = "https://github.com/ThioJoe/jpeg2png/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = !stdenv.hostPlatform.isLinux; # Only tested on Linux. Contributions welcome.

```suggestion
```
