From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Mon, 18 Nov 2024 11:56:26 +0000
Message-ID: <277773.rc1846461818@nixpkgs.nixlore.dev>
In-Reply-To: <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev> <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#discussion_r1846461818
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      pkg-config
> +      tesseract5
> +    ]
> +    ++ lib.optional withCuneiform cuneiform
> +    ++ lib.optional withGocr gocr
> +    ++ lib.optional withOcrad ocrad;
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
