From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:48:06 +0000
Message-ID: <289760.rc1818025650@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.58a161052bf6@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.58a161052bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818025650
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable_homoglyphs/default.nix b/pkgs/development/python-modules/confusable_homoglyphs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +    ftp_proxy=http://invalid.org ${python.pythonOnBuildForHost.interpreter} -m unittest tests/*.py
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "A homoglyph is one of two or more graphemes, characters, or glyphs with shapes that appear identical or very similar.";

```suggestion
    description = "Library to detect homoglyphs (graphemes, characters, or glyphs with very similar shapes)";
```
