From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plandex,plandex-server: init at 1.1.1
Date: Wed, 24 Jul 2024 16:05:20 +0000
Message-ID: <328865.rc1690080990@nixpkgs.nixlore.dev>
In-Reply-To: <328865.patch.081d6924b1b3@nixpkgs.nixlore.dev>
References: <328865@nixpkgs.nixlore.dev> <328865.patch.081d6924b1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328865#discussion_r1690080990
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeCheckInputs = [ git ];
> +
> +  sourceRoot = "${src.name}/app/server";
> +
> +  vendorHash = "sha256-uarTWteOoAjzEHSnbZo+fEPELerpuL7UNA5pdGP5CMY=";
> +
> +  meta = {
> +    description = "AI driven development in your terminal. Designed for large, real-world tasks. Server part.";

```suggestion
    description = "AI driven development in your terminal. Designed for large, real-world tasks. Server part";
```
