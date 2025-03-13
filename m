From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretty-php: init at 0.4.92
Date: Thu, 13 Mar 2025 08:53:09 +0000
Message-ID: <389375.rc1993050283@nixpkgs.nixlore.dev>
In-Reply-To: <389375.patch.79d823a8f20c@nixpkgs.nixlore.dev>
References: <389375@nixpkgs.nixlore.dev> <389375.patch.79d823a8f20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389375#discussion_r1993050283
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretty-php/package.nix b/pkgs/by-name/pr/pretty-php/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorHash = "sha256-V1oqMnDJgWujQXJJqyc2cvEvBbFv+KdXjXfb+sxs8/8=";
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$TMPDIR pretty-php --version";
> +    };

```suggestion
    };
    updateScript = nix-update-script { };
```
