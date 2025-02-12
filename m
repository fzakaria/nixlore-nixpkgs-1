From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-hyprcursor: init at 0.3.2
Date: Wed, 12 Feb 2025 01:58:18 +0000
Message-ID: <381133.rc1951868974@nixpkgs.nixlore.dev>
In-Reply-To: <381133.patch.df71ff4dd5d9@nixpkgs.nixlore.dev>
References: <381133@nixpkgs.nixlore.dev> <381133.patch.df71ff4dd5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381133#discussion_r1951868974
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-hyprcursor/package.nix b/pkgs/by-name/ro/rose-pine-hyprcursor/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Rose Pine theme for Hyprcursor";
> +    homepage = "https://github.com/ndom91/rose-pine-hyprcursor";

```suggestion
    homepage = "https://github.com/ndom91/rose-pine-hyprcursor";
    changelog = "https://github.com/ndom91/rose-pine-hyprcursor/releases/tag/v${finalAttrs.version}/CHANGELOG.md"
```
