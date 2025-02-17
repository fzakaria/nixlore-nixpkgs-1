From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 12:59:16 +0000
Message-ID: <382774.rc1958192417@nixpkgs.nixlore.dev>
In-Reply-To: <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958192417
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +          '';
> +    };
> +
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A fast command-line tool for JSON Schema validation";

```suggestion
    description = "Fast command-line tool for JSON Schema validation";
```
