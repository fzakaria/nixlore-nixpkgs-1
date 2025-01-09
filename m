From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Thu, 09 Jan 2025 17:37:28 +0000
Message-ID: <367239.rc1909212602@nixpkgs.nixlore.dev>
In-Reply-To: <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev> <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#discussion_r1909212602
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +  };
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Quickly generate color schemes for waybar from an image.";

```suggestion
    description = "Image-based color scheme generator for Waybar";
```
