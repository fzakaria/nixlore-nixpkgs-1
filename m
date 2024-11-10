From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owocr: init at 1.7.5-unstable-2024-06-26; python312Packages.{azure-ai-vision-imageanalysis,pyperclipfix,ewmhlib,pymonctl,winbox,winct}: init
Date: Sun, 10 Nov 2024 16:47:09 +0000
Message-ID: <335869.rc1835737902@nixpkgs.nixlore.dev>
In-Reply-To: <335869.patch.2bb86d54bf05@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev> <335869.patch.2bb86d54bf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869#discussion_r1835737902
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "Optical character recognition for Japanese text";
> +    license = lib.licenses.asl20;
> +  };

```suggestion
  meta = {
    description = "Optical character recognition for Japanese text";
    homepage = "https://github.com/AuroraWright/owocr";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ sigmanificient ];
  };
```
New packages must have a maintainer.
