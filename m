From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:01:48 +0000
Message-ID: <355785.rc1843062754@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843062754
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-Xr9tRiP1hW+aFs9FnPvPkeJ0/LtJI57cjWY5bZQaRTQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs_22

```suggestion
    nodejs
```
