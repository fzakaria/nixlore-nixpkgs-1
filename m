From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshelter: init at 0.18
Date: Sun, 17 Nov 2024 16:22:29 +0000
Message-ID: <322934.rc1845514584@nixpkgs.nixlore.dev>
In-Reply-To: <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev> <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934#discussion_r1845514584
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jshelter/package.nix b/pkgs/by-name/js/jshelter/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    license = with lib.licenses; [
> +      cc0
> +      cc-by-40
> +      fdl13Plus
> +      gpl3Plus
> +      mit
> +      mpl20
> +    ]; # + CC-BY-ND-4.0

```suggestion
    ]; # + CC-BY-ND-4.0
```
Which is an unfree license if I'm not mistaken. (no derivatives)
