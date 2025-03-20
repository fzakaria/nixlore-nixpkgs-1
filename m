From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genealogos: init at 1.0.0
Date: Thu, 20 Mar 2025 19:50:16 +0000
Message-ID: <309849.rc2006347045@nixpkgs.nixlore.dev>
In-Reply-To: <309849.patch.766bdd1d2c8a@nixpkgs.nixlore.dev>
References: <309849@nixpkgs.nixlore.dev> <309849.patch.766bdd1d2c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309849#discussion_r2006347045
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/genealogos/default.nix b/pkgs/development/tools/genealogos/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      nativeBuildInputs = [ pkg-config ];
> +      buildInputs = [ openssl ];
> +
> +      # Since most tests were removed, just skip testing
> +      doCheck = false;
> +
> +      meta = with lib; {
> +        description = "A Nix sbom generator";

```suggestion
        description = "Nix sbom generator";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
