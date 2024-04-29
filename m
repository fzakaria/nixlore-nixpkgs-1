From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: init at 1.0.1
Date: Mon, 29 Apr 2024 23:33:17 +0000
Message-ID: <307857.rc1583908811@nixpkgs.nixlore.dev>
In-Reply-To: <307857.patch.defd2784227f@nixpkgs.nixlore.dev>
References: <307857@nixpkgs.nixlore.dev> <307857.patch.defd2784227f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307857#discussion_r1583908811
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/FineFindus/Hieroglyphic/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/FineFindus/Hieroglyphic/releases/tag/v${finalAttrs.version}";
```
