From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Sat, 01 Feb 2025 20:09:37 +0000
Message-ID: <378105.rc1938337412@nixpkgs.nixlore.dev>
In-Reply-To: <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev> <378105.patch.7fecb860b9c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#discussion_r1938337412
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leo-lang/package.nix b/pkgs/by-name/le/leo-lang/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Functional, statically-typed programming language built for writing private applications.";

```suggestion
    description = "Functional, statically-typed programming language built for writing private applications";
```
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
