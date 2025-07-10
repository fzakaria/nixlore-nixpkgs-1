From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extract-dtb: init at 1.2.3
Date: Thu, 10 Jul 2025 01:19:39 +0000
Message-ID: <423755.rc2196301440@nixpkgs.nixlore.dev>
In-Reply-To: <423755.patch.69ddebb5c7cc@nixpkgs.nixlore.dev>
References: <423755@nixpkgs.nixlore.dev> <423755.patch.69ddebb5c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423755#discussion_r2196301440
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-dtb/package.nix b/pkgs/by-name/ex/extract-dtb/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "Extract device tree blobs (dtb) from kernel images";
> +    homepage = "https://github.com/PabloCastellano/extract-dtb";

```suggestion
    homepage = "https://github.com/PabloCastellano/extract-dtb";
    changelog = "https://github.com/PabloCastellano/extract-dtb/releases/tag/${version}";
```
