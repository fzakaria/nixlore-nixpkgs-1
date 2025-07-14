From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.restriction-card: init at 1.2.19
Date: Mon, 14 Jul 2025 07:06:12 +0000
Message-ID: <424387.rc2204006765@nixpkgs.nixlore.dev>
In-Reply-To: <424387.patch.089a8d87cb08@nixpkgs.nixlore.dev>
References: <424387@nixpkgs.nixlore.dev> <424387.patch.089a8d87cb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424387#discussion_r2204006765
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir $out
> +    install -m0644 dist/restriction-card.js $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Apply restrictions to Lovelace cards";

```suggestion
    changelog = "https://github.com/iantrich/restriction-card/releases/tag/${finalAttrs.src.tag}";
    description = "Apply restrictions to Lovelace cards";
```
