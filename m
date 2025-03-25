From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Tue, 25 Mar 2025 13:26:41 +0000
Message-ID: <393066.rc2012097557@nixpkgs.nixlore.dev>
In-Reply-To: <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2012097557
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit version;
> +
> +  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";
> +
> +  src = fetchFromGitHub {
> +    owner = "jbensmann";
> +    repo = "mouseless";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
