From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:28:40 +0000
Message-ID: <369283.rc1902056015@nixpkgs.nixlore.dev>
In-Reply-To: <369283.r2529521597@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.r2529521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902056015
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/oxifmt.nix b/pkgs/development/typst-packages/oxifmt.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "typst-oxifmt";
> +    rev = "v${version}";
> +    hash = "sha256-OJpkUsoAOHHn7T2O+wICW4nLJ+epkAOfe5R1pMhv1MQ=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/PgBiel/typst-oxifmt";
> +    description = "Convenient Rust-like string formatting in Typst (previously \"typst-strfmt\")";

```suggestion
    description = "Convenient Rust-like string formatting in Typst";
```
Information like a package's previous name is best left to `longDescription`, or omitted entirely.
