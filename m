From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 14:03:44 +0000
Message-ID: <382774.rc1958294430@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958192417@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958192417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958294430
X-GitHub-Login: kachick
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

https://github.com/NixOS/nixpkgs/blob/f47ba1d9e9218f3b8571331a297ae343bc07339f/pkgs/README.md?plain=1#L406

Sorry, overlooked 🙇‍♂️
