From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Wed, 30 Oct 2024 18:28:58 +0000
Message-ID: <352098.rc1823185006@nixpkgs.nixlore.dev>
In-Reply-To: <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1823185006
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "A Sphinx extension to display a JSON Schema";
> +    homepage = "https://github.com/lnoor/sphinx-jsonschema";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [
> +      JulianFP
> +    ];
> +  };

```suggestion
  meta = {
    description = "A Sphinx extension to display a JSON Schema";
    homepage = "https://github.com/lnoor/sphinx-jsonschema";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      JulianFP
    ];
  };
```
