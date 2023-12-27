From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Wed, 27 Dec 2023 08:05:34 +0000
Message-ID: <275614.rc1436827684@nixpkgs.nixlore.dev>
In-Reply-To: <275614.patch.111c8d73a479@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev> <275614.patch.111c8d73a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#discussion_r1436827684
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2675,19 +2675,24 @@ self: super: {
> [...]
> +      version = "12.0.2";
> +      src = pkgs.fetchFromGitHub {
> +        owner = "PostgREST";
> +        repo = "postgrest";
> +        rev = "v${version}";
> +        hash = "sha256-fpGeL8R6hziEtIgHUMfWLF7JAjo3FDYQw3xPSeQH+to=";
> +      };
> +    })

```suggestion
    (self.generateOptparseApplicativeCompletions [ "postgrest" ])
    })
```
