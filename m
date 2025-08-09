From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Sat, 09 Aug 2025 09:50:24 +0000
Message-ID: <392643.rc2264636993@nixpkgs.nixlore.dev>
In-Reply-To: <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev> <392643.patch.efca6b2cab78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#discussion_r2264636993
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    helm
> +    sops
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Helm plugin to encrypt secrets with SOPS";

```suggestion
    description = "Helm plugin to encrypt secrets with SOPS";
```
Not start with the definite or an indefinite article.
