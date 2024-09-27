From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqruff: init at 0.17.0
Date: Fri, 27 Sep 2024 10:49:43 +0000
Message-ID: <342435.rc1778428032@nixpkgs.nixlore.dev>
In-Reply-To: <342435.patch.139cb739fd98@nixpkgs.nixlore.dev>
References: <342435@nixpkgs.nixlore.dev> <342435.patch.139cb739fd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342435#discussion_r1778428032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  stdenv,
> +  darwin,
> +  rust-jemalloc-sys,
> +}:

```suggestion
  rust-jemalloc-sys,
  sqruff,
}:
```
