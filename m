From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shittier: init at unstable-2023-12-22
Date: Mon, 19 Feb 2024 12:36:58 +0000
Message-ID: <289931.rc1494487502@nixpkgs.nixlore.dev>
In-Reply-To: <289931.patch.560f6dfb3e6e@nixpkgs.nixlore.dev>
References: <289931@nixpkgs.nixlore.dev> <289931.patch.560f6dfb3e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289931#discussion_r1494487502
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shittier/package.nix b/pkgs/by-name/sh/shittier/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "shittier";
> +  # No tagged release on GitHub yet
> +  # Commit corresponds to release tagged as 0.1.1 on [npm](https://www.npmjs.com/package/shittier)
> +  # See issue https://github.com/rohitdhas/shittier/issues/7
> +  version = "unstable-2023-12-22";

```suggestion
  version = "0-unstable-2023-12-22";
```
