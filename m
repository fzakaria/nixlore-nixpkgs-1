From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Wed, 12 Mar 2025 21:44:16 +0000
Message-ID: <377379.rc1992337615@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1992337615
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  # writetopdf
> +  wkhtmltopdf,
> +  pdftk,
> +  librsvg,
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "pdftowrite";
> +  version = "2021.05.03";

```suggestion
  version = "2021.05.03";
  pyproject = true;
```
