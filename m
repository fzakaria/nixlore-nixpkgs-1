From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pixel-font-knife: init at 0.0.7
Date: Tue, 19 Nov 2024 08:32:41 +0000
Message-ID: <354122.rc1847892226@nixpkgs.nixlore.dev>
In-Reply-To: <354122.patch.0eb4e5bf71fe@nixpkgs.nixlore.dev>
References: <354122@nixpkgs.nixlore.dev> <354122.patch.0eb4e5bf71fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354122#discussion_r1847892226
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  pythonImportsCheck = [ "pixel_font_knife" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/TakWolf/pixel-font-knife";
> +    description = "A set of pixel font utilities";

```suggestion
    description = "Set of pixel font utilities";
```
