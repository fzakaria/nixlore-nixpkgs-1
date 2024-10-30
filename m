From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Wed, 30 Oct 2024 23:11:46 +0000
Message-ID: <352098.rc1823578237@nixpkgs.nixlore.dev>
In-Reply-To: <352098.rc1823185006@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.rc1823185006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1823578237
X-GitHub-Login: JulianFP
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

I know that with lib is discouraged on the top of a derivation or module, but is that that true for small attribute sets as well? Just asking because I have seen that being done like this a lot (especially in the meta attrset) and I want to make sure that I understand this right for the next time :D
