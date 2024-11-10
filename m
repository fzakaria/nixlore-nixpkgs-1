From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owocr: init at 1.7.5-unstable-2024-06-26; python312Packages.{azure-ai-vision-imageanalysis,pyperclipfix,ewmhlib,pymonctl,winbox,winct}: init
Date: Sun, 10 Nov 2024 16:51:16 +0000
Message-ID: <335869.rc1835738580@nixpkgs.nixlore.dev>
In-Reply-To: <335869.patch.35840986b6f9@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev> <335869.patch.35840986b6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869#discussion_r1835738580
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywinctl/default.nix b/pkgs/development/python-modules/pywinctl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # requires x session (use ewmhlib)
> +  pythonImportsCheck = [ ];
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/Kalmat/PyWinCtl";
> +    license = lib.licenses.bsd3;
> +    description = " Cross-Platform module to get info on and control windows on screen";

```suggestion
    description = "Cross-Platform module to get info on and control windows on screen";
```
