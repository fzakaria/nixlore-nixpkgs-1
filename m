From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 3.1.1
Date: Wed, 21 Aug 2024 21:03:05 +0000
Message-ID: <333514.rc1725752148@nixpkgs.nixlore.dev>
In-Reply-To: <333514.patch.89162a75ab2c@nixpkgs.nixlore.dev>
References: <333514@nixpkgs.nixlore.dev> <333514.patch.89162a75ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333514#discussion_r1725752148
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +let
> +  pname = "ente-auth";
> +  version = "3.1.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ente-io/ente/releases/download/auth-v${version}/ente-auth-v${version}-x86_64.AppImage";
> +    hash = "sha256-WtFoqW++U+BoDUW1lc6xMJDCC1r2+O/fci492P2iVDg=";

```
error: hash mismatch in fixed-output derivation '/nix/store/xvkjfr0bw2322p2bznw772n9y0c3wn8d-ente-auth-v3.1.1-x86_64.AppImage.drv':
         specified: sha256-WtFoqW++U+BoDUW1lc6xMJDCC1r2+O/fci492P2iVDg=
            got:    sha256-RcH+1YM6gPneVbv158LejClkrCNnAwr6K5hKbcyvTMI=
```
