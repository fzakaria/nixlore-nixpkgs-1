From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2024-08-12 -> 2024-08-19
Date: Sat, 24 Aug 2024 04:18:30 +0000
Message-ID: <336938.rc1729720544@nixpkgs.nixlore.dev>
In-Reply-To: <336938.patch.a54c49fda003@nixpkgs.nixlore.dev>
References: <336938@nixpkgs.nixlore.dev> <336938.patch.a54c49fda003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336938#discussion_r1729720544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -13,14 +13,14 @@
> [...]
> +  cargoHash = "sha256-+zwjyTzcfUu5V6+j9r+tu7pcf40OzQ4mlE8VlZielVI=";
>  
>    src = fetchFromGitHub {
>      owner = "rust-lang";
>      repo = "rust-analyzer";
>      rev = version;
> -    sha256 = "sha256-xAxVDxuvCs8WWkrxVWjCiqxTkHhGj7sSppr1YMuEdT8=";
> +    sha256 = "sha256-x/RXN/ougJ1IEoBKrY0UijB530OfOfICK4KPa3Kj9Bk=";

```suggestion
    hash = "sha256-x/RXN/ougJ1IEoBKrY0UijB530OfOfICK4KPa3Kj9Bk=";
```
