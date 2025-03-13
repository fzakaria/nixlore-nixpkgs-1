From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftowrite: init at 2021.05.03
Date: Thu, 13 Mar 2025 19:18:17 +0000
Message-ID: <377379.rc1994170406@nixpkgs.nixlore.dev>
In-Reply-To: <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
References: <377379@nixpkgs.nixlore.dev> <377379.patch.722d3cb4a8a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377379#discussion_r1994170406
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftowrite/package.nix b/pkgs/by-name/pd/pdftowrite/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  libxml2,
> +  libxslt,
> +  # writetopdf
> +  wkhtmltopdf,
> +  pdftk,
> +  librsvg,
> +}:
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
