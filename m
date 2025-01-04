From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Sat, 04 Jan 2025 17:15:26 +0000
Message-ID: <313991.rc1903127810@nixpkgs.nixlore.dev>
In-Reply-To: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1903127810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "db840e1a460537cf4f90c2a88cffe11ef354dd9f";
> +    sha256 = "sha256-S5F7I6rDxtLSVlq7VLJkfghX+scudK9WZmOcDHmehM8=";
> +  };
> +
> +  vendorHash = "sha256-YU/iQnZs4/oUiJw3syW1jxEpeQLyOMElsjzWCNsucds=";
> +
> +  meta = with lib; {
> +    description = "A XSD to Go/C/Java/Rust/TypeScript code generator";

```suggestion
    description = "XSD to Go/C/Java/Rust/TypeScript code generator";
```
