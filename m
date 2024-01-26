From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-fuzz: 0.11.3 -> 0.11.4
Date: Fri, 26 Jan 2024 03:21:02 +0000
Message-ID: <283909.rc1467188652@nixpkgs.nixlore.dev>
In-Reply-To: <283909.patch.0f51210defe4@nixpkgs.nixlore.dev>
References: <283909@nixpkgs.nixlore.dev> <283909.patch.0f51210defe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283909#discussion_r1467188652
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-fuzz/default.nix b/pkgs/development/tools/rust/cargo-fuzz/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.11.4";
>  
>    src = fetchFromGitHub {
>      owner = "rust-fuzz";
>      repo = "cargo-fuzz";
>      rev = version;
> -    sha256 = "sha256-itChRuBl5n6lo/d7F5pVth5EbtWPleBcE8ReErmfv9M=";
> +    sha256 = "sha256-+k1kHiHRQER/8JTOeQdxcbsfMvS6eC74Wkd9IlLldok=";

```suggestion
    hash = "sha256-+k1kHiHRQER/8JTOeQdxcbsfMvS6eC74Wkd9IlLldok=";
```
