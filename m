From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soundconverter: 4.0.3 -> 4.0.5
Date: Wed, 24 Apr 2024 05:42:28 +0000
Message-ID: <306447.rc1577298080@nixpkgs.nixlore.dev>
In-Reply-To: <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
References: <306447@nixpkgs.nixlore.dev> <306447.patch.5e94864f85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306447#discussion_r1577298080
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    xvfb-run python tests/test.py
> +    runHook postCheck
> +  '';
> +
> +  # Fixes https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/#ssec-gnome-common-issues-double-wrapped

```suggestion
```
