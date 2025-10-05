From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: add mkStructuredType
Date: Sun, 05 Oct 2025 13:59:50 +0000
Message-ID: <372501.rc2404499474@nixpkgs.nixlore.dev>
In-Reply-To: <372501.patch.c5cdad7dd4cc@nixpkgs.nixlore.dev>
References: <372501@nixpkgs.nixlore.dev> <372501.patch.c5cdad7dd4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372501#discussion_r2404499474
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -126,27 +126,42 @@ optionalAttrs allowAliases aliases
>  
>    php = (import ./formats/php/default.nix { inherit lib pkgs; }).format;
>  
> +  /*
> +    Creates a structured value type suitable for serialization formats.
> +
> +    Parameters:
> +    - typeName: String describing the format (e.g. "JSON", "YAML", "XML")

`nullable` is missing.
