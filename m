From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-lsp-server: init at 0.4.7 + deps
Date: Wed, 23 Apr 2025 08:17:49 +0000
Message-ID: <400634.rc2055508314@nixpkgs.nixlore.dev>
In-Reply-To: <400634.patch.0411fb2bb942@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev> <400634.patch.0411fb2bb942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634#discussion_r2055508314
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-srfi-145/package.nix b/pkgs/by-name/gu/guile-srfi-145/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  stdenv,
> +  fetchFromGitea,
> +  guile,
> +  guile-irregex,
> +}:
> +stdenv.mkDerivation {
> +  pname = "guile-srfi-145";
> +  version = "unstable-2023-06-04";

```suggestion
  version = "0-unstable-2023-06-04";
```

Versions must start with a digit, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
