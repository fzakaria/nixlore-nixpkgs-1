From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 12 Mar 2025 11:11:26 +0000
Message-ID: <377379.rc1991238613@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1991238613
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  makeWrapper,
> +  versionCheckHook,
> +  nix-update-script,
> +
> +  # shared
> +  gzip,
> +  # pdftowrite
> +  poppler_utils,

```suggestion
  poppler-utils,
```
poppler_utils is an alias and shouldn't be used in nixpkgs.
