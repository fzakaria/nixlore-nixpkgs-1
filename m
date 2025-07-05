From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: init at 0.5.0
Date: Sat, 05 Jul 2025 02:44:30 +0000
Message-ID: <391139.rc2186449304@nixpkgs.nixlore.dev>
In-Reply-To: <391139.patch.0e13c2d6f8ba@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev> <391139.patch.0e13c2d6f8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139#discussion_r2186449304
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoHash = "sha256-hjWPWNwZxJkuoFuEUuf7SOSJ4CEtqwCOV5ZM7CGtvfY=";
> +
> +  meta = {
> +    description = "Screensavers for your terminal";
> +    homepage = "https://github.com/Seebass22/terminal-toys";
> +    changelog = "https://github.com/Seebass22/terminal-toys/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
```
