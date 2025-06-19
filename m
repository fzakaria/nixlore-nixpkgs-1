From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 18:38:45 +0000
Message-ID: <392710.rc2157506540@nixpkgs.nixlore.dev>
In-Reply-To: <392710.patch.136519ba0aae@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.patch.136519ba0aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2157506540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6047,6 +6047,7 @@ with pkgs;
>      cargo-pgrx_0_12_0_alpha_1
>      cargo-pgrx_0_12_5
>      cargo-pgrx_0_12_6
> +    cargo-pgrx_0_14_1
>      ;
>    cargo-pgrx = cargo-pgrx_0_12_6;

```suggestion
    cargo-pgrx_0_14_1
    ;
  cargo-pgrx = cargo-pgrx_0_14_1;
```
